From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.installed-tests.gjs: fix build
Date: Fri, 28 Aug 2026 10:18:12 +0000
Message-ID: <557190.c5451328014@nixpkgs.nixlore.dev>
In-Reply-To: <557190@nixpkgs.nixlore.dev>
References: <557190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557190#issuecomment-5451328014
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWICT these are only test dependencies. Take a look at the errors thrown in the Hydra logs: gtk3 is already a test-only dependency (and I don't think a hard dependency on gtk3 is intended) and regress is from https://gitlab.gnome.org/GNOME/gobject-introspection-tests.

But I just noticed that `minijasmine` is already wrapped with `GI_TYPELIB_PATH` in the gjs derivation, so I'll just add gobject-introspection there.
