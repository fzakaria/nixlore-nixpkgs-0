From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Tracking] vendor patches from opened prs
Date: Fri, 02 Jan 2026 22:57:39 +0000
Message-ID: <476406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476406
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per https://github.com/NixOS/nixpkgs/tree/master/pkgs#patches:
> *When adding patches in this manner you should be reasonably sure that the used URL is stable. Patches referencing open pull requests will change when the PR is updated and code forges (such as GitHub) usually garbage collect commits that are no longer reachable due to rebases/amends.*
> 
> *In the following cases, a .patch file should be added to Nixpkgs repository, instead of retrieved:
[...]
• has a high chance to disappear in the future due to unstable or unreliable URLs*

Many patches are currently using commits from opened pr and are subject to this issue. Lets fix this

```bash
nix run nixpkgs#ripgrep -- -U -n \
  'fetchpatch2?\s*\{[^}]*?\burl\s*=\s*"([^"]+)";' -r '$1' \
  pkgs | grep "github.com"
```

> [!NOTE]
> When opening a pr, make sure to reference this tracking issue, so it appears below! This will help me to track it in the list

---
GitHub: https://github.com/NixOS/nixpkgs/issues/476406
