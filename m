From: "ooonea" <ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] claude-desktop: init at 4.4212.0
Date: Sat, 25 Jul 2026 13:29:35 +0000
Message-ID: <537215.c5078662722@nixpkgs.nixlore.dev>
In-Reply-To: <537215@nixpkgs.nixlore.dev>
References: <537215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537215#issuecomment-5078662722
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for adding the maintainer entries — eval is green again.

Heads-up before merge: the apt channel has moved on — **1.24012.9** is now the latest in the index (the PR pins 1.17377.0), and the bump is unfortunately not hash-only.

Since 1.24012.x, `.vite/build/index.js` in `app.asar` is a ~773-byte stub: the two Cowork VM literal arrays this PR patches (OVMF and virtiofsd) now live in `.vite/build/index.chunk-<hash>.js`, and the hash rotates every release (`index.chunk-BskK_q3u.js` at 1.24012.0 — verified on a live install). So the current `substituteInPlace --replace-fail` on the hardcoded `index.js` path will fail the build on any 1.24012.x bump. That's the fail-fast doing its job, but it means every bump needs a manual fix unless the target is resolved dynamically, e.g.:
```bash
# the chunk carrying the Cowork VM literals rotates its name every release
coworkJs=$(grep -rl '/usr/libexec/virtiofsd' .vite/build)
if [ "$(printf '%s\n' "$coworkJs" | wc -l)" -ne 1 ]; then
  echo "expected exactly one file with the Cowork literals, got: $coworkJs" >&2
  exit 1
fi
substituteInPlace "$coworkJs" --replace-fail ... --replace-fail ...
```
(`update.sh` only bumps version+hash, so nothing to change there once package.nix resolves the file itself.)

Two smaller notes for the bump:
- The arm64 branch of the new asar references `/usr/share/AAVMF/AAVMF_CODE.fd` once; your FHS symlinks already cover that literal path, so nothing to change there as long as the FHS layer stays.
- Hashes for 1.24012.9 from the apt index, if useful: amd64 `sha256-MC5tII3YyOnlIGfaoo7zsRcaFhNYb9DhC+3GQiJbbuE=`, arm64 `sha256-Gpvhd7BjNluS5SL+3RnIfa9uvJKp9xEhvf9ynifeQIw=`.

Happy to test the bumped build on a live NixOS install (Cowork VM included) once pushed.
