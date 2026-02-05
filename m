From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome: allow user to configure state dir
Date: Thu, 05 Feb 2026 12:13:05 +0000
Message-ID: <486701.c3853264671@nixpkgs.nixlore.dev>
In-Reply-To: <486701@nixpkgs.nixlore.dev>
References: <486701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486701#issuecomment-3853264671
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also use impermanence and in this case it should suffice to use impermance to add `/var/lib/private/esphome` to your persisted directories, which should then just automatically install a bind mount. 

Adding an option to change directories like this usually comes with some caveats, for example having to disable ProtectHome, disabling other hardening options or disabling DynamicUser (which then requires a real uid allocation on which we are short for system services). All of this just makes the service more complex, so if this can be solved with a simple bind mount, I would first advocate to use those and only add options to change the directory if there's a good reason to do so.

Is there any reason a bind mount would not work for your usecase?
