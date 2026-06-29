From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome-device-builder: init at 1.6.1
Date: Mon, 29 Jun 2026 15:48:37 +0000
Message-ID: <535285.c4834416230@nixpkgs.nixlore.dev>
In-Reply-To: <535285@nixpkgs.nixlore.dev>
References: <535285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535285#issuecomment-4834416230
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@karlbeecken Yes, I skip it for now, even though it makes me a little uneasy since I'm assuming there's two possible root causes here:
- The [test in question uses multiprocessing](https://github.com/esphome/device-builder/blob/c81c64e30e0c55330450f02478ffead0fdabffba/tests/e2e/slow/boards/test_create_all_boards.py#L61-L70), perhaps the individual tests would run through fine but e.g. resource contention causes boards to timeout. The test also uses `tempfile.TemporaryDirectory()`, perhaps there is some sandboxing issue involved.
- But I could also fathom our nonstandard platformio packaging to cause some issues. That is kind of out of scope for this PR, but if I find the time I would like to look into moving esptool and platformio to python-modules to get rid of the hacks we currently have there.
