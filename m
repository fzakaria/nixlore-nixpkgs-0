From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libjxl/jpegli: File conflict for 'benchmark_xl'
Date: Sat, 20 Jun 2026 01:18:51 +0000
Message-ID: <533459.c4755844148@nixpkgs.nixlore.dev>
In-Reply-To: <533459@nixpkgs.nixlore.dev>
References: <533459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533459#issuecomment-4755844148
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked into this shortly, trying to fix it by making a `benchmark` build output for `benchmark_xl` for each package, but having done that, it surfaces the next similar error:

```
pkgs.buildEnv error: two given paths contain a conflicting subpath:
  `/nix/store/blbb95jznq5bmksnn4r9434ah7gb2z4p-jpegli-0-unstable-2026-04-30/lib/libjxl_cms.so' and
  `/nix/store/q1m3cyr7h0hk06h7cxbfpl2dc2j0k786-libjxl-0.11.2/lib/libjxl_cms.so'
```

Looks like both packages also install shared libraries:

```
lib/libjxl_cms.so
lib/libjxl_threads.so
lib/libjxl_extras_codec.a
```

Maybe a `lib`+`bin` output split can fix that?
