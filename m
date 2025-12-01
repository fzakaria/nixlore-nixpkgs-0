From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/paisa: XDG_HOME HOME and config files missing
Date: Mon, 01 Dec 2025 02:13:54 +0000
Message-ID: <466708.c3594234254@nixpkgs.nixlore.dev>
In-Reply-To: <466708@nixpkgs.nixlore.dev>
References: <466708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466708#issuecomment-3594234254
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you do set `$HOME` you get a file in `$HOME/.cache/paisa/ledger` which has `451` permissions (??) and contains `// DUMMY FILE THAT WILL GET REPLACED DURING RELEASE`, which it tries to execute, leading to `permission denied` in the UI

EDIT:
This is actually documented in the nixos manual..
https://github.com/skowalak/nixpkgs/blob/e33d7087b616869cd4874ead7400256170057ed9/nixos/modules/services/misc/paisa.md

So this is expected ig. The module should probably just add a specific one to path without needing to do this though
