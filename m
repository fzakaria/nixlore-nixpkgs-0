From: "d2weber" <d2weber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deltatouch: 1.14.3 -> 2.22.0
Date: Wed, 05 Nov 2025 11:32:52 +0000
Message-ID: <457975.rc2494081764@nixpkgs.nixlore.dev>
In-Reply-To: <457975.patch.23bc5f181bd1@nixpkgs.nixlore.dev>
References: <457975@nixpkgs.nixlore.dev> <457975.patch.23bc5f181bd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457975#discussion_r2494081764
X-GitHub-Login: d2weber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deltatouch/package.nix b/pkgs/by-name/de/deltatouch/package.nix
> @@ -32,50 +32,29 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      lomiri.lomiri-ui-toolkit
>      lomiri.lomiri-ui-extras
>      lomiri.lomiri-api
>      lomiri.qqc2-suru-style
> +    quirc
>    ];
>  
> -  postPatch = ''

There is an Issue in deltatouch v2.22.0 which has been fixed upstream: https://codeberg.org/lk108/deltatouch/pulls/106

As a temporary workaround to build v2.22.0 you could add:
```
  postPatch = ''
    ls src/plugins/DeltaHandler/contactsmodel.h
    sed -i 's/void addIdToMemberlist(uint32_t contactId);//' src/plugins/DeltaHandler/contactsmodel.h
  '';
```
Then the app works just fine in my tests.
