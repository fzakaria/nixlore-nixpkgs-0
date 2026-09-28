From: "whananaki" <whananaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] widevine-cdm: 4.10.3050.0 -> 4.10.3112.0 and update build process
Date: Mon, 28 Sep 2026 09:34:16 +0000
Message-ID: <553148.c5867279179@nixpkgs.nixlore.dev>
In-Reply-To: <553148@nixpkgs.nixlore.dev>
References: <553148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553148#issuecomment-5867279179
X-GitHub-Login: whananaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the widevine-cdm package version should be the version of widevine that the package uses which is widevine version 4.10.3057.0 (from "version" key in manifest.json) in this case rather than the version of the package being the version of Google Chrome that the package extracts widevine from which is this case is 152.0.7977.82.

What do you think @fmbearmf @jlamur ?

Can we simply put:
"version"  = "4.10.3057.0"; 
"googleChromeVersion"  = "152.0.7977.82";

and update update.py to programmatically set version from the "version" key in the widevine manifest.json?
