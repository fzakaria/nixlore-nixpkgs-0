From: "mimame" <mimame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] htslib: 1.22 -> 1.24; samtools: 1.22.1 -> 1.24; bcftools: 1.22 -> 1.24
Date: Sun, 25 Oct 2026 21:18:52 +0000
Message-ID: <578983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578983
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supersedes #514848 — many thanks to @kybe236 for the original bumps and the nixpkgs-review-gha diagnostics; his three commits are kept here as-is.

samtools: 1.22.1 -> 1.24
Diff: https://github.com/samtools/samtools/compare/1.22.1...1.24

bcftools: 1.22 -> 1.24
Diff: https://github.com/samtools/bcftools/compare/1.22...1.24

htslib: 1.22 -> 1.24
Diff: https://github.com/samtools/htslib/compare/1.22...1.24

htslib 1.24 additionally fixes the s3_seek regression from 1.23 and bundles the 10+ security advisories; samtools/bcftools 1.24 report no functional changes beyond bundling htslib 1.24.

Downstream fixes required by the update (all root-caused locally):
- htslib: skip the ref-cache test on Darwin. It starts loopback HTTP servers which fail under the Darwin sandbox; `REF_CACHE_TEST_OPTS=` skips exactly that test (356 others still run). This also unblocks the darwin fallout in the earlier review runs, which all cascaded from htslib.
- perlPackages.BioDBHTS: t/05vcf.t hardcodes packed GT values predating htslib 1.22 prefixed phasing; use Debian's patch, forwarded to Ensembl/Bio-DB-HTS#112.
- python3Packages.cyvcf2: `genotype.array()`/`phased()` read the phase bit from the second allele slot, which is the next sample's for haploid records — wrong since htslib >= 1.22 marks haploid genotypes phased. Debian patch, forwarded as brentp/cyvcf2#336. `test_genotypes` passes.

The GT-phasing patches are by Andreas Tille <tille@debian.org>, maintained in Debian and forwarded upstream (credited via Co-authored-by trailers).

Unrelated known-broken (identical on master, not touched here): vep via kent-335 (gcc regression in bundled code), hap-py via python314Packages.bx_python (already fixed in #558193, approved, pending merge). FYI @GaetanLepage's #578268 edits the same bcftools file — this PR should land first.

Since 1.22 -> 1.24 changes GT phasing semantics for code linking against the shared htslib, would reviewers like a Nixpkgs release note?

### AI disclosure

Diagnosis, the BioDBHTS/cyvcf2 investigation, nix expression edits, commit messages and this summary were produced with `opencode` (model `qwen3.8-flash`). All output was manually reviewed, and every conclusion was verified by local builds and test runs. The substantive code fixes are by Andreas Tille (Debian) and the version bumps are by @kybe236, per the `Co-authored-by`/authorship in the commits. Commits carry `Assisted-by: opencode:qwen3.8-flash` trailers as required by the [automation/AI policy].

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`. (samtools view/sort/index/CRAM/faidx, bgzip/tabix/htsfile, bcftools view/mpileup+call)
  - [X] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage]. (local build of all revdeps instead; GHA run welcome — and @Hythera, since the Darwin issue was sandbox-specific, a native re-run of the ref-cache skip would be great)
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/578983
base-commit: 5ca6ce805e0354ca2e4495e52b4ee12915a70ee0
