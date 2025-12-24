From: "poyo86" <poyo86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] virtualgamepad-pc: init at 0.4.1
Date: Wed, 24 Dec 2025 03:41:15 +0000
Message-ID: <473749.c3688562671@nixpkgs.nixlore.dev>
In-Reply-To: <473749@nixpkgs.nixlore.dev>
References: <473749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473749#issuecomment-3688562671
X-GitHub-Login: poyo86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [build instructions](https://github.com/kitswas/VirtualGamePad-PC/blob/main/Build.md) recommended fetching submodules, however I found this to be inefficient for several reasons: it fetched a library that was already packaged in nixpkgs (qrcodegencpp) and built it, and it fetched doxygen-awesome-css which we don't actually need. So I instead of specifying `fetchSubmodules = true` I manually fetched the only submodule we actually need, and patched the source code so that it uses the already packaged qrcodegencpp instead of building it from scratch. I hope this was the correct decision.
