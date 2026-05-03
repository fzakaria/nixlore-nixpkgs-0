From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] treewide: almost-drop KF5
Date: Sun, 03 May 2026 08:03:34 +0000
Message-ID: <513691.rc3177817822@nixpkgs.nixlore.dev>
In-Reply-To: <513691.patch.e12830446f50@nixpkgs.nixlore.dev>
References: <513691@nixpkgs.nixlore.dev> <513691.patch.e12830446f50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513691#discussion_r3177817822
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1000,6 +999,8 @@ mapAliases {
>    k3s_1_30 = throw "'k3s_1_30' has been removed from nixpkgs as it has reached end of life"; # Added 2025-09-01
>    k3s_1_31 = throw "'k3s_1_31' has been removed from nixpkgs as it has reached end of life"; # Added 2025-12-08
>    k3s_1_32 = throw "'k3s_1_32' has been removed from nixpkgs as it has reached end of life"; # Added 2026-03-31
> +  k4dirstat = throw "'k4dirstat' has been removed due to outdated KF5 dependencies; consider using 'qdirstat' instead."; # Added 2026-05-01

👍 - I guess we could 

```suggestion
  k4dirstat = warnAlias "'k4dirstat' has been removed in favor of 'qdirstat' due to outdated KF5 dependencies" qdirstat; # Added 2026-05-01
```

but `throw` is fine with me as well.
