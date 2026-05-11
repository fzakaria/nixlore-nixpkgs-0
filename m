From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qbittorrent: fix legacy default mode on declarative installs
Date: Mon, 11 May 2026 08:27:51 +0000
Message-ID: <518616.c4418824503@nixpkgs.nixlore.dev>
In-Reply-To: <518616@nixpkgs.nixlore.dev>
References: <518616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518616#issuecomment-4418824503
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice. I think leveraging the module system more is a good way to go about this. I haven't seen `isDefined` before and there also doesn't seem to be a whole lot of documentation about it. Maybe it's more of an internal function? Good to learn something new anyways.

Looking at the code I do like the current version. From a users perspective it might be a bit confusing to not have a default value for `serverConfig`. No default means the user should supply it. Without any values I would suspect an error. But because of the `isDefined` check it doesn't evaluate the submodules and doesn't create any errors. I guess with a default for `serverConfig` in place the `isDefined` check always returns true? Did you try that out?
