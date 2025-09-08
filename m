From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piliplus: init at 1.1.4.1
Date: Mon, 08 Sep 2025 03:40:05 +0000
Message-ID: <436676.c3264470097@nixpkgs.nixlore.dev>
In-Reply-To: <436676@nixpkgs.nixlore.dev>
References: <436676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436676#issuecomment-3264470097
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can disable the unsupported `resetApplicationScreenBrightness`.
```bash
      substituteInPlace lib/pages/video/view.dart \
        --replace-fail "ScreenBrightness.instance.resetApplicationScreenBrightness();" "if (!Platform.isLinux) { ScreenBrightness.instance.resetApplicationScreenBrightness(); }"
      substituteInPlace lib/pages/live_room/view.dart \
        --replace-fail "ScreenBrightness.instance.resetApplicationScreenBrightness();" "if (!Platform.isLinux) { ScreenBrightness.instance.resetApplicationScreenBrightness(); }"
```
