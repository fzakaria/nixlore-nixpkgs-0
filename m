From: "henningphan" <henningphan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zookeeper: replace outdated log4j with logback.xml
Date: Sun, 31 Aug 2025 18:02:36 +0000
Message-ID: <434309.c3240309821@nixpkgs.nixlore.dev>
In-Reply-To: <434309@nixpkgs.nixlore.dev>
References: <434309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434309#issuecomment-3240309821
X-GitHub-Login: henningphan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I sort of knew the solution would work, I have now verified it locally. 

So I createtd a runNixOSTest, that just started the service with the default logging settings and verified that the command `journalctl -u zookeeper` doesnt contain the word DEBUG and confirmed that to be true and quit the test.

Then I changed the services.zookeeper.logging default to replace INFO with DEBUG, and started the test and confirmed that `journalctl -u zookeeper` contained more output and the word DEBUG.

The conclusion is that it listens on the logback.xml and that the change is working.

If that is sufficient then please merge it, if not I hope you tell me whats missing. @aanderse
