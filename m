From: "jed-richards" <jed-richards@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llm-perplexity: 2025.10.0 -> 2025.12.0
Date: Tue, 23 Dec 2025 14:44:40 +0000
Message-ID: <473441.c3686891398@nixpkgs.nixlore.dev>
In-Reply-To: <473441@nixpkgs.nixlore.dev>
References: <473441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473441#issuecomment-3686891398
X-GitHub-Login: jed-richards
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM!

---

I validated that I could build the package and the appropriate paths were added to the `/nix/store`. Note, this package does not build a binary, so there is no `/nix/store/m918wckjnp320sc932kkf45fqfcvsk9f-python3.13-llm-perplexity-2025.12.0/bin` as expected.
```bash
# Build
nix-build -A python3Packages.llm-perplexity https://github.com/r-ryantm/nixpkgs/archive/f2911fe1a9e4e1e523743f9fab3f232fff3d10a6.tar.gz

# Validate /nix/store
ls -al /nix/store/m918wckjnp320sc932kkf45fqfcvsk9f-python3.13-llm-perplexity-2025.12.0
```
---

Then, I validated that I could actually run a nix shell that has access to the new version.
```bash
nix-shell -I nixpkgs=https://github.com/r-ryantm/nixpkgs/archive/f2911fe1a9e4e1e523743f9fab3f232fff3d10a6.tar.gz -p 'python3.withPackages (ps: [ps.llm ps.llm-perplexity])' --run "llm plugins"
```
The expected output being:
```json
[
  {
    "name": "llm-perplexity",
    "hooks": [
      "register_models"
    ],
    "version": "2025.12.0"
  }
]
```
https://github.com/user-attachments/assets/164e46f2-96df-4260-9c04-dcfed5a2cfaa
