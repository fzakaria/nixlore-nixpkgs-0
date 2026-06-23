From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reapply "pkgs-lib/formats: Use .attrs.json directly for TOML"
Date: Tue, 23 Jun 2026 15:11:49 +0000
Message-ID: <534615.rc3460814137@nixpkgs.nixlore.dev>
In-Reply-To: <534615.patch.f995f8cca862@nixpkgs.nixlore.dev>
References: <534615@nixpkgs.nixlore.dev> <534615.patch.f995f8cca862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534615#discussion_r3460814137
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix

Could you add a:

```nix
shouldFail {
  format = formats.toml { };
  input = null;
}
```
test case, just to prove that the format's `type` rejects null values?
