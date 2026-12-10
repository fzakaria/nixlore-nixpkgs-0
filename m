From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] defold: init at 1.14.2
Date: Thu, 10 Dec 2026 20:03:37 +0000
Message-ID: <459070.rc4878435060@nixpkgs.nixlore.dev>
In-Reply-To: <459070.patch.af7cd7ce1552@nixpkgs.nixlore.dev>
References: <459070@nixpkgs.nixlore.dev> <459070.patch.af7cd7ce1552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459070#discussion_r4878435060
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210200337.TDnopIEL8FnL6c5TR0frCefqmTVoZ5GZWJq3OTXjc4E@z>

> diff --git a/pkgs/by-name/de/defold/package.nix b/pkgs/by-name/de/defold/package.nix
> @@ -0,0 +1,189 @@
> [...]
> +      # Scale the UI
> +      sed -i "s|^linux =|linux = -Dglass.gtk.uiScale=${uiScale}|" $out/share/defold/config
> +      addDriverRunpath $out/share/defold/Defold
> +
> +      makeWrapper "$out/share/defold/Defold" "$out/bin/Defold" --prefix LD_LIBRARY_PATH : ${openjdk25}/lib/openjdk/lib
> +      makeWrapper ${lib.getExe' openjdk25 "java"} "$out/bin/defold-bob" --add-flags "--enable-native-access=ALL-UNNAMED -cp $(echo $out/share/defold/packages/defold-*.jar) com.dynamo.bob.Bob"
> +    '';
> +

```suggestion

doInstallCheck = true;
nativeInstallCheckInputs = [ versionCheckHook ];
versionCheckProgram = "${placeholder "out"}/bin/defold-bob";

```

Since the CLI tool was added, we should probably add a versionCheckHook that runs it to verify the version.
