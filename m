From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/esphome: Fails to build device image due to missing `sh` binary
Date: Thu, 12 Nov 2026 18:22:29 +0000
Message-ID: <586902.c6832200931@nixpkgs.nixlore.dev>
In-Reply-To: <586902@nixpkgs.nixlore.dev>
References: <586902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/586902#issuecomment-6832200931
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the detailed report and tracing down the issue!
My rough first idea is that we should probably add bash to PATH via the wrapper.

Tbh, parts of esphome packaging are already quite messy due to platformio doing lots of weird things (installing frameworks/toolchains/packaging at runtime), but for now I can't really think of a better solution than just keeping patching things left and right.
