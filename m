From: "quentinmit" <quentinmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qmk: compile firmware fails with "Could not find module appdirs!"
Date: Fri, 14 Nov 2025 05:32:05 +0000
Message-ID: <436315.c3530902239@nixpkgs.nixlore.dev>
In-Reply-To: <436315@nixpkgs.nixlore.dev>
References: <436315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436315#issuecomment-3530902239
X-GitHub-Login: quentinmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After commenting out `appdirs` in `requirements.txt`, `qmk compile -kb framework/ansi -km default` works perfectly. This is not actually due to Framework maintaining a fork - it's just due to compiling a QMK version from before https://github.com/qmk/qmk_firmware/commit/6693a30671a5bb690e395cf64c8a0a949123f401

Given that this affects upstream QMK as well, can we have `appdirs` added as a dependency of the `qmk` package so that pre-August-2024 QMK versions can be compiled? Or a patch to ignore `appdirs` if found in `requirements.txt`.
