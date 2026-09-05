From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libjpeg_turbo: 3.1.4.1 -> 3.2.0
Date: Sat, 05 Sep 2026 13:21:37 +0000
Message-ID: <560100.c5552101876@nixpkgs.nixlore.dev>
In-Reply-To: <560100@nixpkgs.nixlore.dev>
References: <560100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560100#issuecomment-5552101876
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wanted to test this and possibly provide a followup PR to set strictDeps/structuredAttrs, but If I set `enableJava = true`, I'm seeing infinite recursion: `libjpeg_turbo <- openjdk <- cups <- libjpeg ( = libjpeg_turbo)` (edit: even before this PR).

oh, really? how are you building it to hit this error? i've tested the build with `nom-build -E 'let pkgs = import ./. {}; in (pkgs.libjpeg.override { enableJava = true; }).out'`, and it builds fine. and evaling `turbovnc` (which sets `enableJava = true;`) is fine too (though i haven't finished building it yet). you definitely can't set it by default across the package set or it will infrec though.
