From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity_4: init at 4.0.0
Date: Mon, 07 Sep 2026 14:19:28 +0000
Message-ID: <559623.c5571978402@nixpkgs.nixlore.dev>
In-Reply-To: <559623@nixpkgs.nixlore.dev>
References: <559623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559623#issuecomment-5571978402
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The review passed compilation and linking, then failed in `macdeployqt` during installation. Audacity declared `MU_COMPILE_INSTALL_QTQML_FILES` but did not use it in the macOS install rules.

I submitted https://github.com/audacity/audacity/pull/12026 to restore the switch. This PR consumes the commit with `fetchpatch2` and disables bundling on Darwin. Nix keeps Qt dependencies in the store and wraps the application.

The install-switch smoke test passed. The Linux derivation is unchanged. This PR still contains one commit: `2b5f1e3a450b4220d7432c3ef8c33d94ed315196`.

New native Darwin review: https://github.com/johnrichardrinehart/nixpkgs-review-gha/actions/runs/34132122437
