From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/userborn: manage /etc/sub{u,g}id
Date: Sat, 11 Apr 2026 03:53:37 +0000
Message-ID: <508608.rc3067550395@nixpkgs.nixlore.dev>
In-Reply-To: <508608.r4093335131@nixpkgs.nixlore.dev>
References: <508608@nixpkgs.nixlore.dev> <508608.r4093335131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508608#discussion_r3067550395
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-subids/src/subid.rs b/pkgs/by-name/ni/nixos-subids/src/subid.rs
> @@ -0,0 +1,348 @@
> [...]
> +    pub fn from_str(s: &str) -> Result<Self> {
> +        let mut db = Self::default();
> +        for (lineno, line) in s.lines().enumerate() {
> +            let line = line.trim();
> +            if line.is_empty() || line.starts_with('#') {
> +                continue;
> +            }
> +            let mut parts = line.splitn(3, ':');

technically:

```suggestion
            let mut parts = line.splitn(3, ':').fuse();
```
