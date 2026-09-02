From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hugging Face Transformers library writes remote code to disk prior to consent check
Date: Wed, 02 Sep 2026 10:05:22 +0000
Message-ID: <559077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/559077
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2478)

## [CVE-2026-80047](https://nvd.nist.gov/vuln/detail/CVE-2026-80047)

**Hugging Face Transformers library writes remote code to disk prior to consent check**
A vulnerability in Hugging Face Transformers (versions >= 4.49.0 and <= 5.8.1) allows remote Python files to be written to local disk without user consent when using GenerativePreTrainedModel.load_custom_generate(). The function fetches and caches a remote module file before performing the required trust_remote_code consent check, inverting the security model enforced by other code-loading paths (such as AutoConfig, AutoModel, and AutoTokenizer). As a result, attacker‑controlled Python code from custom_generate/generate.py is copied into the user’s ~/.cache/huggingface/modules directory even if the user declines the trust prompt. Although execution is correctly gated, the file write is not reversible and can persist across sessions. This can lead to persistent, unauthorized files on disk and stale cache collisions where cached attacker code may later be executed during trusted model loads. The issue stems from an unconditional file write in dynamic_module_utils.py prior to any trust verification.

### References

- https://github.com/huggingface/transformers
- https://kb.cert.org/vuls/id/456290
- https://www.kb.cert.org/vuls/id/456290

### Affected packages

- `python313Packages.transformers` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.transformers+in%3Atitle+-%3E+in%3Atitle))
  - 5.5.4@nixos-26.05
  - 5.5.4@nixos-unstable
- `python314Packages.transformers` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.transformers+in%3Atitle+-%3E+in%3Atitle))
  - 5.5.4@nixos-26.05
  - 5.5.4@nixos-unstable
Affected package maintainers: cc @happysalada, @pashashocky, @GaetanLepage

### Additional comment
```
Needs a backport/bump on stable
```
# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/559077
