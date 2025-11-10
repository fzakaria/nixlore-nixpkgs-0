From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_androidenv.emulateApp:_default_argument_values_cause_?= =?utf-8?q?=E2=80=9CError:_Package_path_is_not_valid._Valid_system_image_p?= =?utf-8?q?aths_are:_null=E2=80=9D?=
Date: Mon, 10 Nov 2025 17:54:43 +0000
Message-ID: <460128.c3513171458@nixpkgs.nixlore.dev>
In-Reply-To: <460128@nixpkgs.nixlore.dev>
References: <460128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460128#issuecomment-3513171458
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Set `abiVersion` and any required fields,\[…\]

[If you don’t specify `abiVersion` when calling the `androidenv.emulateApp` function, then it uses `"x86"` as its default value.](https://github.com/NixOS/nixpkgs/blob/b325b41336b05a5ab88310f2c2ff07f1c209c96c/pkgs/development/mobile/androidenv/emulate-app.nix#L12) If `"x86"` is not a valid value for `abiVersion`, then `androidenv.emulateApp` has a bad default attribute value which would be a bug. The documentation that you linked to explicitly sets `abiVersion` to `"x86"` which would also be a bug if `"x86"` is not a valid value for `abiVersion`.

Also, I did set all of the required fields. [Every attribute in `androidenv.emulateApp`’s argument has a default value except for `name`.](https://github.com/NixOS/nixpkgs/blob/b325b41336b05a5ab88310f2c2ff07f1c209c96c/pkgs/development/mobile/androidenv/emulate-app.nix#L8-L33) If you need to set certain attributes manually, then either those attributes should not have a default value so that you get an error if they aren’t specified or there should be some other mechanism that gives the user an error or warning if they aren’t specified (like setting `meta.broken` or something).

So this issue should remain open because there’s a problem with the default attributes for `androidenv.emulateApp`’s argument. Also, this is not a duplicate of #187853 because in that issue, they specified a few important attributes manually rather than using the default values for everything except for `name`.
