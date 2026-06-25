From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/systemd-xdg-autostart: init
Date: Thu, 25 Jun 2026 20:08:26 +0000
Message-ID: <522341.c4803726000@nixpkgs.nixlore.dev>
In-Reply-To: <522341@nixpkgs.nixlore.dev>
References: <522341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522341#issuecomment-4803726000
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Couldn't we just simply either wait for the generated autostart unit in the positive test case [...] ?

No, because the unit is of type `exec` and so using `wait_for_unit` will most likely raise an error. I say "most likely" because, depending on timing, there's a very small chance it would succeed. This problem is why I actually check `state["ActiveState"] == "inactive" and "ExecMainExitTimestamp" in state`.

The alternative would be to wait for the file to be created instead, as I did previously in the original version of the PR. ~~However, if we want to do more complex tests like checking if certain programs are running after autostart, and those programs are spawned by autostart units, then I think we'd need to do something very similar to what is currently being done in this PR.~~ (we could poll until pgrep returns true in these situations, I guess)

> Couldn't we [...] simply verify that the autostart unit does not exist in the negative one?

Yes, this should be okay assuming that systemd doesn't change the naming convention of the autostart units.


---

I still think that keeping `wait_for_autostart` is the best approach... It is complex, but it is versatile and can be used for any kind of tests that we come up with in the future.
