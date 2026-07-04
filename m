From: "robertjakub" <robertjakub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calendar-cli: fix build on darwin
Date: Sat, 04 Jul 2026 19:03:19 +0000
Message-ID: <497560.c4883496347@nixpkgs.nixlore.dev>
In-Reply-To: <497560@nixpkgs.nixlore.dev>
References: <497560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497560#issuecomment-4883496347
X-GitHub-Login: robertjakub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > unfortunately, the test cleans the os.environ (including the $HOME)
> 
> Why don't we patch the test to keep $HOME?

This is not as straightforward as it seems. The test attempts to initialize a client without environment variables or a configuration file, in which case it should return None. We need to investigate why the open function (via pyfakefs) is interpreting the configuration file as a directory. 

Additionally, I need to verify whether the caldav package (and the test) also fails to build on Linux, or if this issue is specific to Darwin.

quick fix: disable test_get_davclient_returns_none_without_env_or_config
