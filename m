From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: update on 2026-05-24
Date: Sun, 24 May 2026 18:04:18 +0000
Message-ID: <523651.rc3295088672@nixpkgs.nixlore.dev>
In-Reply-To: <523651.rc3294928758@nixpkgs.nixlore.dev>
References: <523651@nixpkgs.nixlore.dev> <523651.rc3294928758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523651#discussion_r3295088672
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1946,16 +1946,12 @@ assertNoAdditions {
> [...]
>      {
>        dependencies = [ kulala-http-grammar ];
> -      buildInputs = [ curl ];
> -
> -      postPatch = ''
> -        substituteInPlace lua/kulala/config/defaults.lua \
> -          --replace-fail 'curl_path = "curl"' 'curl_path = "${lib.getExe curl}"'
> -      '';

I use kulala for GraphQL, and it seems like it is broken. Just gives me `No requests found in the document`

```graphql
GRAPHQL https://api.github.com/graphql HTTP/1.1
Accept: application/json

query User() {
  viewer {
    bio
  }
}
```
