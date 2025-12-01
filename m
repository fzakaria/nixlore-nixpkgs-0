From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] external-editor-revived: init at 1.2.0
Date: Mon, 01 Dec 2025 18:54:03 +0000
Message-ID: <450497.rc2578259605@nixpkgs.nixlore.dev>
In-Reply-To: <450497.patch.7db13770c99b@nixpkgs.nixlore.dev>
References: <450497@nixpkgs.nixlore.dev> <450497.patch.7db13770c99b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450497#discussion_r2578259605
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/external-editor-revived/package.nix b/pkgs/by-name/ex/external-editor-revived/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    sha256 = "sha256-K5agRpFJ8iqvPnx3IIMTvrkObT/GB962EtdvWf7Eq4w=";
> +  };
> +
> +  cargoHash = "sha256-QYSsdEBNwjpR7lppyOcsc0F8ombBY+dlFRY1GO/D8so=";
> +
> +  postInstall = ''
> +    mkdir -p "$out/lib/mozilla/native-messaging-hosts"
> +    sed -e "s|@PREFIX@|$out|g" '${./native-messaging.json}' >"$out/lib/mozilla/native-messaging-hosts/external_editor_revived.json"

```suggestion
    substitute '${./native-messaging.json}' "$out/lib/mozilla/native-messaging-hosts/external_editor_revived.json" \
      --replace-fail "@OUT@" "$out"
```
that one will fail, if nothing matches
