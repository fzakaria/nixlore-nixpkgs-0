From: "toimine" <toimine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_samplv1:_doesn=E2=80=99t_get_detected_by_DAWs?=
Date: Mon, 14 Sep 2026 14:15:45 +0000
Message-ID: <554999.c5665402244@nixpkgs.nixlore.dev>
In-Reply-To: <554999@nixpkgs.nixlore.dev>
References: <554999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554999#issuecomment-5665402244
X-GitHub-Login: toimine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve checked the issues some more, and it looks like there was a pull request that got closed by the person who submitted it. Another person commenting on it suggested a change to the package.nix, but I could not manage to add it myself. I’ve tried adding an override, which crashed the rebuild command, and even though I tried reading how to contribute to Nixpkgs, it flew over my head. 
However, I still managed to fix it.
Turns out the LV2 version of the plugin is installed to /nix/store/big hash number-samplv1-1.4.2/nix/store/big hash number-samplv1-1.4.2/lib/lv2 for some reason, so if you take the .txt file I had uploaded, add
`      + ":${pkgs.samplv1}${pkgs.samplv1}/lib/${format}";`
between lines 8 and 9, then put that in your configuration.nix and rebuild, then it works.
