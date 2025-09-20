From: "Nyxvectar" <Nyxvectar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dingtalk: init linux at 8.1.0.6021101 and darwin at 8.2.10
Date: Sat, 20 Sep 2025 15:04:33 +0000
Message-ID: <431371.c3315038446@nixpkgs.nixlore.dev>
In-Reply-To: <431371@nixpkgs.nixlore.dev>
References: <431371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431371#issuecomment-3315038446
X-GitHub-Login: Nyxvectar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's correct. There's an issue with the stable 25.05 version:

```
auto-patchelf: 5 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libpangox-1.0.so.0 wanted by /nix/store/b7nr1vfb2aqbl5kcr94z784c3cgylb7p-dingtalk-7.6.45.5062501/app/dingtalk/libgtkglext-x11-1.0.so.0
error: auto-patchelf could not satisfy dependency libpangox-1.0.so.0 wanted by /nix/store/b7nr1vfb2aqbl5kcr94z784c3cgylb7p-dingtalk-7.6.45.5062501/app/dingtalk/libgtkglext-x11-1.0.so
error: auto-patchelf could not satisfy dependency libldap_r-2.4.so.2 wanted by /nix/store/b7nr1vfb2aqbl5kcr94z784c3cgylb7p-dingtalk-7.6.45.5062501/app/dingtalk/libcurl.so.4
error: auto-patchelf could not satisfy dependency liblber-2.4.so.2 wanted by /nix/store/b7nr1vfb2aqbl5kcr94z784c3cgylb7p-dingtalk-7.6.45.5062501/app/dingtalk/libcurl.so.4
error: auto-patchelf could not satisfy dependency libpangox-1.0.so.0 wanted by /nix/store/b7nr1vfb2aqbl5kcr94z784c3cgylb7p-dingtalk-7.6.45.5062501/app/dingtalk/libgdkglext-x11-1.0.so.0
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
```

It appears that DingTalk depends on an older version of OpenLDAP (maybe just openldap 2.4) Additionally, the `pangox` isn't provided by the `pango` package, and `pangox` has been obsolete for quite some time. These 2 missing need to be solved, but the last update of their sources in this certain version ~~can be tracked to 2014 and 2015 or earlier~~ ? ? 

I have converted this pull request into a draft.
