From: "axodentally" <axodentally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zotero-mcp: init at 0.15.1
Date: Fri, 23 Oct 2026 12:29:01 +0000
Message-ID: <563759.rc4359507474@nixpkgs.nixlore.dev>
In-Reply-To: <563759.patch.0ebed8dae6c9@nixpkgs.nixlore.dev>
References: <563759@nixpkgs.nixlore.dev> <563759.patch.0ebed8dae6c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563759#discussion_r4359507474
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyzotero/default.nix b/pkgs/development/python-modules/pyzotero/default.nix

this should not be removed, but instead updated to what is currently in the pyproject.toml for version 1.14.0.

And that would be:
```
"uv_build>=0.8.14,<0.12.0"
```
otherwise building fails as soon as uv_build gets updated in nixpkgs, which currently is the case: pyzotero of this PR does not build because it fails with:
```
┃        > ERROR Unmet dependencies (checked against /nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14):
┃        >      uv_build<0.12.0,>=0.8.14
┃        >              wanted: <0.12.0,>=0.8.14
┃        >              found: 0.12.5
```
