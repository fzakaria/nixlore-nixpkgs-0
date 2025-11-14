From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_androidenv.emulateApp:_default_argument_values_cause_?= =?utf-8?q?=E2=80=9CError:_Package_path_is_not_valid._Valid_system_image_p?= =?utf-8?q?aths_are:_null=E2=80=9D?=
Date: Fri, 14 Nov 2025 03:08:32 +0000
Message-ID: <460128.c3530623287@nixpkgs.nixlore.dev>
In-Reply-To: <460128@nixpkgs.nixlore.dev>
References: <460128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460128#issuecomment-3530623287
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `repo.json` appears to be the source of truth yes.
If you go back to say, platform version 15, things look a bit different:

```
$ cat pkgs/development/mobile/androidenv/repo.json | jq '.images."15".default | keys'
[
  "armeabi-v7a",
  "x86"
]
```

Based on `pkgs/development/mobile/androidenv/update.rb` and `pkgs/development/mobile/androidenv/fetchrepo.sh` it seems that these are all the architectures that google is making available, i.e. this json is automatically generated not a manually curated list. As newer platform versions don't seem to support `"x86"` anymore, I don't think anyone will object to changing the default value from `"x86"` to `"x86_64"` if you're willing to submit a PR - but really the valid combinations will depend entirely on the platform version, and users using `androidenv` should be aware of this and how to identify what architectures are valid.
