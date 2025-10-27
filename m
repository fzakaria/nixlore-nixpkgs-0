From: "jed-richards" <jed-richards@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llm-perplexity: 2025.6.0 -> 2025.10.0
Date: Mon, 27 Oct 2025 19:48:49 +0000
Message-ID: <456238.r3385210293@nixpkgs.nixlore.dev>
In-Reply-To: <456238@nixpkgs.nixlore.dev>
References: <456238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456238#pullrequestreview-3385210293
X-GitHub-Login: jed-richards
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM!

---

I validated that I could build the package and the appropriate paths were added to the `/nix/store`. Note, this package does not build a binary, so there is no `/nix/store/y18qll7wzmm3cmidiv9z0g6i5vqs3x98-python3.13-llm-perplexity-2025.10.0/bin` as expected.
```bash
# Build
nix-build -A python3Packages.llm-perplexity https://github.com/r-ryantm/nixpkgs/archive/124fecf2823c5658d635dc178fe490cc21bfb43e.tar.gz

# Validate /nix/store
ls -la /nix/store/y18qll7wzmm3cmidiv9z0g6i5vqs3x98-python3.13-llm-perplexity-2025.10.0
```
---

Then, I validated that I could actually run a nix shell that has access to the new version.
```bash
nix-shell -I nixpkgs=https://github.com/r-ryantm/nixpkgs/archive/124fecf2823c5658d635dc178fe490cc21bfb43e.tar.gz -p 'python3.withPackages (ps: [ps.llm ps.llm-perplexity])' --run "llm plugins"
```
The expected output being:
```json
[
  {
    "name": "llm-perplexity",
    "hooks": [
      "register_models"
    ],
    "version": "2025.10.0"
  }
]
```
https://github.com/user-attachments/assets/290a9da6-c66d-48c9-a0fa-7ff5d08c6c59

Reviewed-by: jed-richards <jed-richards@users.noreply.github.com>
