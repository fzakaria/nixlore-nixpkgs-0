From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sc-controller: 0.7.2 -> 0.7.6
Date: Mon, 09 Nov 2026 17:49:37 +0000
Message-ID: <581441.c6747290036@nixpkgs.nixlore.dev>
In-Reply-To: <581441@nixpkgs.nixlore.dev>
References: <581441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581441#issuecomment-6747290036
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, theming and transparency are broken for me as well, but at least the OSD and keyboard are working, now.

The dialog windows don't seem to have the proper WM hints, which causes my tiling WM not to make them floating and mess them up.

The class string is also wrong, but this is probably our fault:
```diff
--WM_CLASS(STRING) = "SC Controller", "SC Controller"
++WM_CLASS(STRING) = ".sc-controller-wrapped", ".sc-controller-wrapped"
```

I don't think there's any particularly interesting feature beside GTK 4, so I would rather update to 0.7.6 and postpost 1.x until the app gets in a better shape. Alternatively, we could keep the old version in a separate package.
