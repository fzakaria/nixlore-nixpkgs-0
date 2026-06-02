From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTest.gitlab.runner: improvements and refactor
Date: Tue, 02 Jun 2026 16:23:23 +0000
Message-ID: <520953.c4604443794@nixpkgs.nixlore.dev>
In-Reply-To: <520953@nixpkgs.nixlore.dev>
References: <520953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520953#issuecomment-4604443794
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@leona-ya: Thanks for the concerns. The PR uses no AI at all, **zero**. So I will add the relevant Git trailers and everything which is needed to clarify this, later...

Maybe not everybody followed these changes on stable at the moment:

- I jumped into the Gitlab maintainers team, cause I maintain the gitlab-runner tests.
- The `gitlab-runner` was untested before and I changed that adding a test which registers the runner etc. (2 runners actually, A simple shell runner and a podman runner)
- The idea of adding a test was actually also to **demonstrate** how one would setup a more complex Gitlab runner podman executor with a shared cache in nix-daemon running in another container.

- Having this example in wiki.nixos I considered first, but I dismissed this idea cause everything posted there gets out of date and I wanted a reference which works, which is maintained by somebody. I though it might be a good idea to add a test to learn about VM tests which at the sametime serves as a copy/pasta example which works out of the box.
  See the documentation with the example here: https://nixos.org/manual/nixos/stable/#module-services-gitlab-runner

- Examples in the NixOS manual are not tested. Mine is cause its the test. There are pros and cons to that.

**So currently I would like to maintain this test**: I just dont have a commit bit, which is also not necessary, but would help (not even sure how one obtains that...)
When I don't anymore want to maintain it, we can still remove the complex example and leave the shell executor in, which is an easy test **and very maintainable**.

What do you think.
