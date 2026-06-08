From: "boris-the-cat-1" <boris-the-cat-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_ente-auth_4.4.17_=E2=86=92_4.4.22?=
Date: Mon, 08 Jun 2026 14:25:24 +0000
Message-ID: <528860.c4649992121@nixpkgs.nixlore.dev>
In-Reply-To: <528860@nixpkgs.nixlore.dev>
References: <528860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528860#issuecomment-4649992121
X-GitHub-Login: boris-the-cat-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

adding another customSourceBuilders key seems to work afaict. 

```
   customSourceBuilders.backup_exclusion =
    { version, src, ... }:
    # There currently is no covenient way to setup the flutter SDK outside of apps
    # and we can't move this to the app's own build phase as it would still reference
    # the immutable source variant without the generated l10n files.
    flutter.buildFlutterApplication {
      inherit version src;
      inherit (src) passthru;
      pname = "ente_backup";
      sourceRoot = "${src.name}/mobile/packages/backup_exclusion";
      pubspecLock = lib.importJSON ./backup_exclusion.pubspec.lock.json;

      buildPhase = ''
        runHook preBuild

        flutter gen-l10n

        runHook postBuild
      '';

      installPhase = ''
        runHook preInstall

        # The $debug output can't be disabled for buildFlutterApplication.
        # The $out structure must match that of ente-auth to correctly resolve
        # the package as pubspec uses relative paths for workspace packages.
        mkdir -p $debug $out/mobile/{apps/auth,packages}
        rm pubspec.lock
        cp -r . $out/mobile/packages/backup_exclusion

        runHook postInstall
      '';
    };
```

i ad-hoced the the corresponding backup_exclusion.pubspec.lock.json so take all of this with a grain of salt.
i also dont know enough about flutter if the pname can actually be freestyled or if this is a bad idea too
