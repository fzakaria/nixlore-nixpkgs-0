From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openocd-adi: init at 0.12.0-1.3.1-1
Date: Fri, 22 May 2026 11:46:35 +0000
Message-ID: <522658.c4518367618@nixpkgs.nixlore.dev>
In-Reply-To: <522658@nixpkgs.nixlore.dev>
References: <522658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522658#issuecomment-4518367618
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @bjornfor It appears to be working properly :) I just connected an ICE1000 to an ADI chip and got a gdb server running.

Nice!
 
> That brings up a question, if you don't mind. Is there a conceptual problem with leaving openocd running for a long period?
> 
> If not, I'd now continue writing a NixOS module which provides a service like we did before for the labgrid-coordinator.
> 
> Are there any objections from your side? If not, I'd write it in a generalized fashion for openocd, with an option to swap which openocd package to use.

My experience / use cases with openocd has always been running it as a short-lived process. I've never felt the need to have a systemd service that runs openocd -- if that is what you mean by a NixOS module for running openocd for a long period.

Doesn't openocd need to be restarted if a target gets power cycled? Won't that mean that users would have to be given root access to restart the openocd service? Isn't that just cumbersome and forces giving needlessly wide permissions to users that otherwise shouldn't need it?

I'm also used to having openocd do stuff on the target device on startup, which would make having it as a service be counter-productive, as I'd have to restart the service to get it to run the init stuff.

But if you think it makes sense, write the NixOS module and see how it works? Maybe openocd has become more "service" oriented lately and I've missed it (quite possible).
