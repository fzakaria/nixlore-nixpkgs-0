From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] formats/plist: support base64 encoded binary data
Date: Mon, 11 May 2026 08:37:45 +0000
Message-ID: <518660.rc3217405887@nixpkgs.nixlore.dev>
In-Reply-To: <518660.patch.e4b1c17ce194@nixpkgs.nixlore.dev>
References: <518660@nixpkgs.nixlore.dev> <518660.patch.e4b1c17ce194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518660#discussion_r3217405887
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -1043,6 +1043,15 @@ rec {
> [...]
> 
> +  # A value produced by `lib.generators.mkPlistData`
> +  plistData = mkOptionType {
> +    name = "plistData";
> +    description = "plist <data> value";
> +    descriptionClass = "noun";
> +    check = x: x._type or null == "plistData" && isString (x.base64 or null);
> +    merge = mergeEqualOption;

If you want to check the validity of the base64, it'd be best to do it in merge using a regex.
- Doesn't need backtracking or a more complicated `merge.v2` implementation
- Can emit a custom error with `throw`

Does the `generate` derivation check the syntax?
