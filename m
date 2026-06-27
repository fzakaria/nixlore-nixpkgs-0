From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] appimageTools: allow `override` and `overrideAppImage`
Date: Sat, 27 Jun 2026 20:04:12 +0000
Message-ID: <536109.c4821036876@nixpkgs.nixlore.dev>
In-Reply-To: <536109@nixpkgs.nixlore.dev>
References: <536109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536109#issuecomment-4821036876
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

note that the current implementation will cause desktop items (or other entries in the original appimage from `appimageTools.extract` bound by let-in) to still refer to the old definition

https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+install+appimageTools.extract&type=code

im thinking of making `extraInstallCommands` in wrap type 2 and pass `appimageContents` as a shell variable so there's no need for `appimageTools.extract` calls
