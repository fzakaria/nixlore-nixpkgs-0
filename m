From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telepresence: remove
Date: Fri, 29 Aug 2025 19:10:09 +0000
Message-ID: <435787.rc2310901306@nixpkgs.nixlore.dev>
In-Reply-To: <435787.patch.039af6c57e09@nixpkgs.nixlore.dev>
References: <435787@nixpkgs.nixlore.dev> <435787.patch.039af6c57e09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435787#discussion_r2310901306
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2169,6 +2169,7 @@ mapAliases {
>    teleport_13 = throw "teleport 13 has been removed as it is EOL. Please upgrade to Teleport 14 or later"; # Added 2024-05-26
>    teleport_14 = throw "teleport 14 has been removed as it is EOL. Please upgrade to Teleport 15 or later"; # Added 2024-10-18
>    teleport_15 = throw "teleport 15 has been removed as it is EOL. Please upgrade to Teleport 16 or later"; # Added 2025-03-28
> +  telepresence = throw "telepresence 1 is from 2020 and is unmaintained, consider upgrading to telepresence2."; # added 2025-08-21

If the plan is to later use this attribute for `telepresence2`, it'd be nice to have that indicated by the error message.

E.g.

```nix
telepresence = throw "'telepresence' has been removed as it is an obsolete and unmaintained version, consider upgrading to 'telepresence2'. Note: 'telepresence' will become an alias for 'telepresence2' in 26.05.";
```

---

Bonus points if we can use `lib.oldestSupportedReleaseIsAtLeast` to create a dynamic alias/removal:

```nix
telepresence = (
  if lib.oldestSupportedReleaseIsAtLeast 2605 then
    lib.id
  else if lib.oldestSupportedReleaseIsAtLeast 2511 then
    lib.warnOnInstantiate "'telepresence' has been updated from v1 to v2. This warning will be dropped after 26.11. Use 'telepresence2' to suppress this warning."
  else 
    throw "'telepresence' v1 has been removed as it is obsolete and unmaintained. Consider upgrading to 'telepresence2'. After 26.05 'telepresence' will be an alias for 'telepresence2'."
) pkgs.telepresence2;
```

Although, this makes me question whether we need the `throw` stage at all; would it be acceptable to go straight to an alias that warns conditionally based on `oldestSupportedReleaseIsAtLeast`?

```nix
telepresence = (
  if lib.oldestSupportedReleaseIsAtLeast 2511 then
    lib.id
  else
    lib.warnOnInstantiate "'telepresence' has been updated from v1 to v2. This warning will be dropped after 26.11. Use 'telepresence2' to suppress this warning."Consider upgrading to 'telepresence2'. After 26.05 'telepresence' will be an alias for 'telepresence2'."
) pkgs.telepresence2;
```
