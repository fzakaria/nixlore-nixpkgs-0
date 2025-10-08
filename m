From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages: migrate to by-name
Date: Wed, 08 Oct 2025 12:24:49 +0000
Message-ID: <449896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449896
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Migrate Python 3 Packages to by-name folder

Fixes #393981

Features:
- Parallel computation
- Dont change any package derivation hashes
- Dont break any packages
- Dont change any other lines.

Evaluate all the packages first, then migrate files, then evaluate again. Compare the derivation hashes to ensure nothing changed.

Remaining packages are best handled manually.

CC @fabaff @mweinelt @natsukium
@infinisil @roberth @GaetanLepage

The python script that creates this
migrate.py
```python
#! /usr/bin/env nix-shell
#! nix-shell -i python3 -p "python3.withPackages (ps: [ ps.tqdm ])"

import os
import sys
import shutil
from tqdm import tqdm
import subprocess
from pathlib import Path
from multiprocessing import Pool, cpu_count
from functools import partial

# Configuration
NIXPKGS_ROOT = Path(__file__).parent
PYTHON_MODULES_DIR = NIXPKGS_ROOT / "pkgs/development/python-modules"
BY_NAME_DIR = PYTHON_MODULES_DIR / "by-name"
PYTHON_PACKAGES_FILE = NIXPKGS_ROOT / "pkgs/top-level/python-packages.nix"
NUM_CORES = 28

# Log files
LOG_DIR = NIXPKGS_ROOT / "logs"
SUCCESS_LOG = LOG_DIR / "successfully-migrated.txt"
FAILED_FIRST_EVAL = LOG_DIR / "failed-first-evaluation.txt"
FAILED_SECOND_EVAL = LOG_DIR / "failed-second-evaluation.txt"
FAILED_HASH_MISMATCH = LOG_DIR / "failed-derivation-hash-mismatch.txt"
FAILED_OTHER = LOG_DIR / "failed-other-errors.txt"

def setup_logging():
    """Create log directory and files"""
    LOG_DIR.mkdir(exist_ok=True)
    for log_file in [SUCCESS_LOG, FAILED_FIRST_EVAL, FAILED_SECOND_EVAL, FAILED_HASH_MISMATCH, FAILED_OTHER]:
        log_file.write_text("")

def log_message(log_file, message):
    """Append message to log file"""
    with open(log_file, 'a') as f:
        f.write(message + '\n')

def eval_package_worker(pkg_name):
    """Worker function to evaluate a single package in parallel"""
    os.environ["NIXPKGS_ALLOW_BROKEN"] = "1"
    os.environ["NIXPKGS_ALLOW_UNFREE"] = "1"
    os.environ["NIXPKGS_ALLOW_INSECURE"] = "1"
    os.environ["NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM"] = "1"

    error_messages = []

    # Try python313 first then fallback to others if none found we will not migrate this package
    for python_version in ["python313", "python312", "python311", "python310"]:
        try:
            result = subprocess.run(
                [
                    "nix-instantiate",
                    "-A",
                    f"{python_version}Packages.{pkg_name}"
                ],
                cwd=NIXPKGS_ROOT,
                capture_output=True,
                text=True,
                timeout=30
            )
            if result.returncode == 0:
                return pkg_name, result.stdout.strip(), None
            else:
                error_messages.append(f"{python_version}: {result.stderr.strip()}")
        except Exception as e:
            error_messages.append(f"{python_version}: {str(e)}")

    return pkg_name, None, "\n".join(error_messages)

def eval_packages_parallel(pkg_names, phase="before"):
    """Evaluate all packages in parallel and return results"""
    print(f"\n🔄 Evaluating {len(pkg_names)} packages in parallel ({phase} migration)...")

    results = {}

    with Pool(processes=NUM_CORES) as pool:
        # Use imap_unordered for better performance with progress bar
        for pkg_name, drv_hash, error in tqdm(
            pool.imap_unordered(eval_package_worker, pkg_names),
            total=len(pkg_names),
            desc=f"Evaluating ({phase})"
        ):
            if drv_hash:
                results[pkg_name] = {'hash': drv_hash, 'error': None}
            else:
                results[pkg_name] = {'hash': None, 'error': error}
                # Write individual error log
                error_log_file = LOG_DIR / f"{pkg_name}-{phase}.txt"
                error_log_file.write_text(error)

    return results

def get_shard(pkg_name):
    """Get 2-character shard name from package name"""
    return pkg_name[:2].lower()

def move_to_by_name(attr_name, folder_name):
    """Move package to by-name structure"""
    shard = get_shard(attr_name)
    src_dir = PYTHON_MODULES_DIR / folder_name
    shard_dir = BY_NAME_DIR / shard
    dest_dir = shard_dir / attr_name

    if not src_dir.exists():
        print(f"    ERROR: Source directory does not exist: {src_dir}")
        return False

    # Create shard directory if needed
    shard_dir.mkdir(parents=True, exist_ok=True)

    # Copy directory
    shutil.copytree(src_dir, dest_dir, dirs_exist_ok=True)

    # Rename default.nix to package.nix
    default_nix = dest_dir / "default.nix"
    package_nix = dest_dir / "package.nix"
    if default_nix.exists():
        default_nix.rename(package_nix)

    return True

def comment_package_line(attr_name):
    """Comment out package line in python-packages.nix"""
    content = PYTHON_PACKAGES_FILE.read_text()
    lines = content.split("\n")
    modified = False

    for i, line in enumerate(lines):
        # Match based on attribute name at the start (handles different folder names)
        stripped = line.strip()
        if stripped.startswith(f"{attr_name} = callPackage ../development/python-modules/"):
            lines[i] = f"# {line}"
            modified = True
            break

    if modified:
        PYTHON_PACKAGES_FILE.write_text("\n".join(lines))

    return modified

def uncomment_package_line(pkg_name):
    """Restore package line in python-packages.nix"""
    content = PYTHON_PACKAGES_FILE.read_text()
    lines = content.split("\n")
    line_starts_with = f"# {pkg_name} = callPackage"
    for i, line in enumerate(lines):
        if line.startswith(line_starts_with):
            # Restore original line
            lines[i] = "  " + line.replace("# ", "")
            break

    PYTHON_PACKAGES_FILE.write_text("\n".join(lines))

def remove_commented_line(pkg_name):
    """Permanently remove commented line from python-packages.nix"""
    content = PYTHON_PACKAGES_FILE.read_text()
    lines = content.split("\n")
    line_includes = f" {pkg_name} = callPackage"
    line_count_before = len(lines)
    lines = [line for line in lines if line_includes not in line]
    assert len(lines) + 1 == line_count_before, f"Line to remove not found for {pkg_name}, or multiple lines found"
    PYTHON_PACKAGES_FILE.write_text("\n".join(lines))

def cleanup_by_name(pkg_name):
    """Remove package from by-name directory"""
    shard = get_shard(pkg_name)
    dest_dir = BY_NAME_DIR / shard / pkg_name

    if dest_dir.exists():
        shutil.rmtree(dest_dir)

def cleanup_original(folder_name):
    """Remove original package directory"""
    src_dir = PYTHON_MODULES_DIR / folder_name
    if src_dir.exists():
        shutil.rmtree(src_dir)

def migrate_package_files(attr_name, folder_name):
    """Migrate package files (sequential, fast operation)"""
    if not move_to_by_name(attr_name, folder_name):
        return False
    if not comment_package_line(attr_name):
        print(f"    ⚠️  Warning: Could not find line to comment: {attr_name}")
    return True

def parse_package_line(line):
    """Parse a line and return (attr_name, folder_name)

    Example: 'pythonefl = callPackage ../development/python-modules/python-efl { };'
    Returns: ('pythonefl', 'python-efl')
    """
    # Extract attribute name (left side of =)
    attr_name = line.split(' = ')[0].strip()

    # Extract folder name from path
    # Find the part after '../development/python-modules/'
    path_marker = '../development/python-modules/'
    start_idx = line.find(path_marker) + len(path_marker)
    end_idx = line.find(' ', start_idx)
    folder_name = line[start_idx:end_idx]

    return attr_name, folder_name

def get_packages_list():
    """Returns list of (attr_name, folder_name) tuples"""
    lines = open('pkgs/top-level/python-packages.nix').readlines()
    packages = [line.strip() for line in lines if '= callPackage ../development/python-modules/' in line]
    # filter if the line has a "("
    packages = [line for line in packages if '(' not in line]
    # filter if the line doesnt have a "{ };"
    packages = [line for line in packages if '{ };' in line]
    # filter if the line doesnt has 3 slashes
    packages = [line for line in packages if line.count('/') == 3]

    # filter out if the line starts with "#"
    packages = [line for line in packages if not line.startswith('#')]

    # these packages's migration breaks stuff
    packages_to_exclude = [
        'setuptools',
        'mypy',
        'pytest',
        'cython',
        'mkdocs-material',
        'bibtexparser',
        'ansible',
        'gradio',
        'extractcode',
        'spacy',
        'sip',
        'pymorphy2',
        'beancount',
        'dnf4',
        'emborg',
        'cbor',
        'conduit',
        'face-recognition',
        'molecule',
        'napalm',
        'pydantic',
        'pymorphy3',
        'sqlalchemy',
        'pleroma-bot',
        'torchaudio',
        'torchvision',
        'typecode',
        'lsprotocol',
        'pygls',
        'sudachidict',
    ]


    packages = [line for line in packages if all(exclude not in line for exclude in packages_to_exclude)]

    # Parse each line to get (attr_name, folder_name) tuples
    return [parse_package_line(line) for line in packages]

def main():
    print("=" * 80)
    print("Python Packages to by-name Migration (PARALLEL)")
    print("=" * 80)
    print(f"Using {NUM_CORES} cores for parallel evaluation\n")

    setup_logging()
    BY_NAME_DIR.mkdir(parents=True, exist_ok=True)

    # Get list of (attr_name, folder_name) tuples
    packages = get_packages_list()
    total = len(packages)

    # Create lookup dict: attr_name -> folder_name
    folder_lookup = {attr_name: folder_name for attr_name, folder_name in packages}
    package_names = [attr_name for attr_name, folder_name in packages]

    print(f"\n📦 Found {total} packages to migrate\n")

    # Statistics
    success_count = 0
    failed_first_eval = 0
    failed_second_eval = 0
    failed_hash_mismatch = 0
    failed_other = 0

    # PHASE 1: Parallel evaluation of all packages (BEFORE migration)
    print("\n" + "=" * 80)
    print("PHASE 1: Evaluating all packages (BEFORE migration)")
    print("=" * 80)

    eval_results_before = eval_packages_parallel(package_names, phase="before")

    # Filter out packages that failed initial evaluation
    packages_to_migrate = []
    for attr_name in package_names:
        if eval_results_before[attr_name]['hash'] is None:
            print(f"❌ {attr_name}: Failed baseline evaluation")
            log_message(FAILED_FIRST_EVAL, attr_name)
            failed_first_eval += 1
        else:
            packages_to_migrate.append(attr_name)

    print(f"\n✅ {len(packages_to_migrate)} packages passed initial evaluation")
    print(f"❌ {failed_first_eval} packages failed initial evaluation")

    # PHASE 2: Sequential migration (fast file operations)
    print("\n" + "=" * 80)
    print("PHASE 2: Migrating package files (sequential)")
    print("=" * 80)

    successfully_migrated_files = []

    for attr_name in tqdm(packages_to_migrate, desc="Migrating files"):
        folder_name = folder_lookup[attr_name]
        if migrate_package_files(attr_name, folder_name):
            successfully_migrated_files.append(attr_name)
        else:
            print(f"❌ {attr_name}: Failed to move files (folder: {folder_name})")
            log_message(FAILED_OTHER, attr_name)
            failed_other += 1

    print(f"\n✅ {len(successfully_migrated_files)} packages migrated successfully")

    # PHASE 3: Parallel evaluation of migrated packages (AFTER migration)
    print("\n" + "=" * 80)
    print("PHASE 3: Evaluating migrated packages (AFTER migration)")
    print("=" * 80)

    eval_results_after = eval_packages_parallel(successfully_migrated_files, phase="after")

    # PHASE 4: Verify and finalize
    print("\n" + "=" * 80)
    print("PHASE 4: Verifying and finalizing migrations")
    print("=" * 80)

    for attr_name in tqdm(successfully_migrated_files, desc="Finalizing"):
        folder_name = folder_lookup[attr_name]
        hash_before = eval_results_before[attr_name]['hash']
        hash_after = eval_results_after[attr_name]['hash']

        if hash_after is None:
            print(f"❌ {attr_name}: Failed evaluation after migration")
            log_message(FAILED_SECOND_EVAL, attr_name)
            failed_second_eval += 1
            uncomment_package_line(attr_name)
            cleanup_by_name(attr_name)
        elif hash_before != hash_after:
            print(f"❌ {attr_name}: Hash mismatch!")
            print(f"   Before: {hash_before}")
            print(f"   After:  {hash_after}")
            log_message(FAILED_HASH_MISMATCH, attr_name)
            failed_hash_mismatch += 1
            uncomment_package_line(attr_name)
            cleanup_by_name(attr_name)
        else:
            # Success! Finalize migration
            remove_commented_line(attr_name)
            cleanup_original(folder_name)
            log_message(SUCCESS_LOG, attr_name)
            success_count += 1

    # Clean up consecutive empty lines in python-packages.nix
    print("Dont forget to run nixfmt for pkgs/top-level/python-packages.nix")


    print("\n" + "=" * 80)
    print("Migration Complete!")
    print("=" * 80)
    print(f"✅ Successfully migrated: {success_count}")
    print(f"❌ Failed (1st eval): {failed_first_eval}")
    print(f"❌ Failed (2nd eval): {failed_second_eval}")
    print(f"❌ Failed (hash mismatch): {failed_hash_mismatch}")
    print(f"❌ Failed (other): {failed_other}")
    print(f"📊 Success rate: {success_count/total*100:.1f}%")


if __name__ == "__main__":
    main()
```
Outputs
```

❯ python migrate.py
================================================================================
Python Packages to by-name Migration (PARALLEL)
================================================================================
Using 28 cores for parallel evaluation


📦 Found 8288 packages to migrate


================================================================================
PHASE 1: Evaluating all packages (BEFORE migration)
================================================================================

🔄 Evaluating 8288 packages in parallel (before migration)...
Evaluating (before): 100%|█████████████████████████████████████████████████████████████████████████████████| 8288/8288 [05:41<00:00, 24.24it/s]
❌ bsddb3: Failed baseline evaluation
❌ dynd: Failed baseline evaluation
❌ hg-commitsigs: Failed baseline evaluation
❌ kaa-base: Failed baseline evaluation
❌ kaa-metadata: Failed baseline evaluation
❌ minichain: Failed baseline evaluation
❌ mmpython: Failed baseline evaluation
❌ modeled: Failed baseline evaluation
❌ moretools: Failed baseline evaluation
❌ nevow: Failed baseline evaluation
❌ obfsproxy: Failed baseline evaluation
❌ paranoid-crypto: Failed baseline evaluation
❌ pkuseg: Failed baseline evaluation
❌ pyptlib: Failed baseline evaluation
❌ pysc2: Failed baseline evaluation
❌ qiskit: Failed baseline evaluation
❌ qiskit-aer: Failed baseline evaluation
❌ qiskit-finance: Failed baseline evaluation
❌ qiskit-ibmq-provider: Failed baseline evaluation
❌ qiskit-ignis: Failed baseline evaluation
❌ qiskit-machine-learning: Failed baseline evaluation
❌ qiskit-nature: Failed baseline evaluation
❌ qiskit-optimization: Failed baseline evaluation
❌ qiskit-terra: Failed baseline evaluation
❌ reno: Failed baseline evaluation
❌ robotframework-tools: Failed baseline evaluation
❌ sleekxmpp: Failed baseline evaluation
❌ zetup: Failed baseline evaluation
❌ zimports: Failed baseline evaluation

✅ 8259 packages passed initial evaluation
❌ 29 packages failed initial evaluation

================================================================================
PHASE 2: Migrating package files (sequential)
================================================================================
Migrating files:  20%|█████████████████▏                                                                  | 1687/8259 [00:02<00:12, 545.45it/s]    ERROR: Source directory does not exist: /home/osbm/Documents/git/nixpkgs/pkgs/development/python-modules/django-jinja
❌ django-jinja: Failed to move files
Migrating files:  22%|██████████████████▎                                                                 | 1798/8259 [00:03<00:11, 543.67it/s]    ERROR: Source directory does not exist: /home/osbm/Documents/git/nixpkgs/pkgs/development/python-modules/dmenu-python
❌ dmenu-python: Failed to move files
Migrating files:  48%|███████████████████████████████████████▉                                            | 3928/8259 [00:07<00:10, 429.85it/s]
    ERROR: Source directory does not exist: /home/osbm/Documents/git/nixpkgs/pkgs/development/python-modules/mkdocs-gitlab
❌ mkdocs-gitlab: Failed to move files
Migrating files:  71%|███████████████████████████████████████████████████████████▊                        | 5878/8259 [00:12<00:06, 389.69it/s]    ERROR: Source directory does not exist: /home/osbm/Documents/git/nixpkgs/pkgs/development/python-modules/pytelegrambotapi
❌ pytelegrambotapi: Failed to move files
Migrating files:  74%|██████████████████████████████████████████████████████████████▏                     | 6113/8259 [00:12<00:05, 389.18it/s]    ERROR: Source directory does not exist: /home/osbm/Documents/git/nixpkgs/pkgs/development/python-modules/pythonefl
❌ pythonefl: Failed to move files
Migrating files:  87%|█████████████████████████████████████████████████████████████████████████▏          | 7198/8259 [00:15<00:02, 355.89it/s]    ERROR: Source directory does not exist: /home/osbm/Documents/git/nixpkgs/pkgs/development/python-modules/sudachidict-core
❌ sudachidict-core: Failed to move files
Migrating files:  89%|███████████████████████████████████████████████████████████████████████████         | 7379/8259 [00:16<00:02, 350.50it/s]    ERROR: Source directory does not exist: /home/osbm/Documents/git/nixpkgs/pkgs/development/python-modules/tidylib
❌ tidylib: Failed to move files
Migrating files: 100%|████████████████████████████████████████████████████████████████████████████████████| 8259/8259 [00:18<00:00, 434.95it/s]

✅ 8252 packages migrated successfully

================================================================================
PHASE 3: Evaluating migrated packages (AFTER migration)
================================================================================

🔄 Evaluating 8252 packages in parallel (after migration)...
Evaluating (after): 100%|██████████████████████████████████████████████████████████████████████████████████| 8252/8252 [06:09<00:00, 22.33it/s]

================================================================================
PHASE 4: Verifying and finalizing migrations
================================================================================
Finalizing: 100%|█████████████████████████████████████████████████████████████████████████████████████████| 8252/8252 [00:10<00:00, 800.55it/s]

🧹 Cleaning up python-packages.nix...

================================================================================
Migration Complete!
================================================================================
✅ Successfully migrated: 8252
❌ Failed (1st eval): 29
❌ Failed (2nd eval): 0
❌ Failed (hash mismatch): 0
❌ Failed (other): 7
📊 Success rate: 99.6%

```
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/449896
base-commit: 3115b13a653d7403b74ca290f009c1a39ebae41a
