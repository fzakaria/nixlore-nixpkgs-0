From: "Seudonym" <Seudonym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/syncthing: fix defaults config and use PATCH for settings
Date: Thu, 11 Jun 2026 10:27:23 +0000
Message-ID: <529449.rc3395120054@nixpkgs.nixlore.dev>
In-Reply-To: <529449.rc3394697002@nixpkgs.nixlore.dev>
References: <529449@nixpkgs.nixlore.dev> <529449.rc3394697002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529449#discussion_r3395120054
X-GitHub-Login: Seudonym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -309,14 +309,39 @@ let
>            "folders"
>            "devices"
>            "guiPasswordFile"
> +          "defaults"
>          ])
>          (map (subOption: ''
> -          curl -X PUT -d ${
> +          curl -X PATCH -d ${

GET request `curl -H "X-API-Key: xxx" http://localhost:8384/rest/config/gui` gives
```json
{
  "enabled": true,
  "address": "127.0.0.1:8384",
  "unixSocketPermissions": "",
  "user": "x",
  "password": "x",
  "authMode": "static",
  "metricsWithoutAuth": false,
  "useTLS": false,
  "apiKey": "xxx",
  "insecureAdminAccess": false,
  "theme": "black",
  "insecureSkipHostcheck": false,
  "insecureAllowFrameLoading": false,
  "sendBasicAuthPrompt": false
}
```

And then if you do a PUT request:
```
curl -X PUT -H "X-API-Key: xxx" -d '{"theme": "black"}' http://localhost:8384/rest/config/gui
```

And then try GET again (```curl -H "X-API-Key: xxx" http://localhost:8384/rest/config/gui```), you can't because the entire object was overwritten. using PATCH will merge your options with the existing ones.
