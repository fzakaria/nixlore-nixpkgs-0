From: "bandithedoge" <bandithedoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlequalizer: init at 1.0.0
Date: Sun, 09 Nov 2025 22:11:04 +0000
Message-ID: <459902.c3508883792@nixpkgs.nixlore.dev>
In-Reply-To: <459902@nixpkgs.nixlore.dev>
References: <459902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459902#issuecomment-3508883792
X-GitHub-Login: bandithedoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The GUIs not opening might be because of JUCE standalones loading X11 libraries at runtime. Try `makeWrapper` or  `patchelf` to add them to the exe's rpath. The following usually works for most plugins that I've packaged in my NUR: https://github.com/bandithedoge/nur-packages/blob/master/utils/juce.nix#L10-L17
