From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flarum: run composer update
Date: Sun, 07 Dec 2025 20:07:48 +0000
Message-ID: <468603.c3623153937@nixpkgs.nixlore.dev>
In-Reply-To: <468603@nixpkgs.nixlore.dev>
References: <468603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468603#issuecomment-3623153937
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem here is that on the Windows Subsystem for Linux, `.bat` files are saved to `vendor/bin` (despite identical lockfiles and package.nix).

```
diffoscope /nix/store/39avipn4mbyz8qadcxz9vlgsdcmmz5yw-flarum-composer-vendor-1.8.1 /nix/store/nj8yc5p4vdl5m8996a4liqpznplk55ik-flarum-composer-vendor-1.8.1
--- /nix/store/39avipn4mbyz8qadcxz9vlgsdcmmz5yw-flarum-composer-vendor-1.8.1
+++ /nix/store/nj8yc5p4vdl5m8996a4liqpznplk55ik-flarum-composer-vendor-1.8.1
│   --- /nix/store/39avipn4mbyz8qadcxz9vlgsdcmmz5yw-flarum-composer-vendor-1.8.1/vendor
├── +++ /nix/store/nj8yc5p4vdl5m8996a4liqpznplk55ik-flarum-composer-vendor-1.8.1/vendor
│ │   --- /nix/store/39avipn4mbyz8qadcxz9vlgsdcmmz5yw-flarum-composer-vendor-1.8.1/vendor/bin
│ ├── +++ /nix/store/nj8yc5p4vdl5m8996a4liqpznplk55ik-flarum-composer-vendor-1.8.1/vendor/bin
│ │ ├── file list
│ │ │ @@ -1,6 +1,12 @@
│ │ │  carbon
│ │ │ +carbon.bat
│ │ │  doctrine-dbal
│ │ │ +doctrine-dbal.bat
│ │ │  lessc
│ │ │ +lessc.bat
│ │ │  minifycss
│ │ │ +minifycss.bat
│ │ │  minifyjs
│ │ │ -yaml-lint
│ │ │ +minifyjs.bat
│ │ │ +yaml-lint
│ │ │ +yaml-lint.bat
```

I will look in to this more later.
