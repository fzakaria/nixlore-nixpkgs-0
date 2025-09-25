From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [25.05] immich: 1.140.1 -> 1.142.0
Date: Thu, 25 Sep 2025 10:50:01 +0000
Message-ID: <445660.c3333377912@nixpkgs.nixlore.dev>
In-Reply-To: <445660@nixpkgs.nixlore.dev>
References: <445660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445660#issuecomment-3333377912
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
machine # [  343.950145] systemd[1]: postgresql.service: start-pre operation timed out. Terminating.
...
machine # [  369.675722] postgresql-pre-start[955]: Success. You can now start the database server using:
```

Seems like systemd times out waiting for postgres to start, but almost half a minute later postgres manages to start properly.
Could this be because ofborg is overwhelmed, or is this a regression?
I'm inclined to say it's the former because on my machine it takes only about 5 seconds for postgresql-pre-start to run (with and without vectorchord). But the log you sent is aarch64 and mine is x86_64, so there could be a difference there.
