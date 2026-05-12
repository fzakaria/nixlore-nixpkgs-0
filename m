From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qbittorrent: fix legacy default mode on declarative installs
Date: Tue, 12 May 2026 08:50:11 +0000
Message-ID: <518616.c4428845125@nixpkgs.nixlore.dev>
In-Reply-To: <518616@nixpkgs.nixlore.dev>
References: <518616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518616#issuecomment-4428845125
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thought some more about this yesterday. The issue is that we use `serverConfig` to decide if we do a declarative setup or not. As the defaults of submodules automatically get merged with `serverConfig` this distinction becomes more complex.`isDefined` does fix this issue by deferring submodule evaluation. But I think not having a default in `serverConfig` is a bit confusing for the user.

So all in all I think for this situation your first approach is better. Although we do merge manually and need to add a note. It allows for easier distinction between declarative and non declarative. Additionally the diff was nice and compact. From the users perspective `serverConfig` behavior is still clear.

Thanks for the exploration of the module option though!
