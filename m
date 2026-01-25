From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vicinae: 0.18.3 -> 0.19.2
Date: Sun, 25 Jan 2026 04:24:09 +0000
Message-ID: <483508.rc2724878413@nixpkgs.nixlore.dev>
In-Reply-To: <483508.patch.447c407daa9f@nixpkgs.nixlore.dev>
References: <483508@nixpkgs.nixlore.dev> <483508.patch.447c407daa9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483508#discussion_r2724878413
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vicinae/package.nix b/pkgs/by-name/vi/vicinae/package.nix

```suggestion
  postFixup = ''
    mkdir -p $out/lib/mozilla/native-messaging-hosts
    substitute \
      $src/lib/browser-extension/native-host/com.vicinae.vicinae.firefox.json.in \
      $out/lib/mozilla/native-messaging-hosts/com.vicinae.vicinae.firefox.json \
      --replace-fail "@NATIVE_HOST_BIN@" "$out/bin/vicinae"
    substituteInPlace $out/share/systemd/user/vicinae.service \
      --replace-fail "/bin/kill" "${lib.getExe' coreutils "kill"}"
```
Note: Adding something like this causes at least the Firefox native messaging host to be installed to the right place when using [the feature in the Nixpkgs Firefox wrapper](https://github.com/NixOS/nixpkgs/blob/21519d1f123e303c8680d124988dd2fa2678ed71/pkgs/applications/networking/browsers/firefox/wrapper.nix#L63). However, I couldn't actually get the extension to work this (though maybe I was just holding it wrong).
