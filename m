From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome-device-builder: init at 1.6.1
Date: Tue, 14 Jul 2026 15:14:21 +0000
Message-ID: <535285.c4970807219@nixpkgs.nixlore.dev>
In-Reply-To: <535285@nixpkgs.nixlore.dev>
References: <535285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535285#issuecomment-4970807219
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am still investigating a minor issue regarding esphome-device-builder. The device state monitor module invokes itself using a subprocess by using the interpreter itself (assuming that the interpreter is in fact able to import all regular modules), which fails since the dependencies only get added to sys.path in the wrapper. Not sure what the best approach might be (there are actually several other places where it will also invoke itself, so in theory it would be a lot easier if the interpreter actually had access to the dependencies).

Edit: I built a hacky solution that inserted a `PYTHONPATH` environment variable to the subprocess call based on `sys.path`, but I'm not really sure whether that is a good idea.
