From: "flyingpeakock" <flyingpeakock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: disable more timing sensitive tests
Date: Wed, 04 Nov 2026 05:58:03 +0000
Message-ID: <582602.c6623796370@nixpkgs.nixlore.dev>
In-Reply-To: <582602@nixpkgs.nixlore.dev>
References: <582602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582602#issuecomment-6623796370
X-GitHub-Login: flyingpeakock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gepbird I'm not sure what is causing the tests to fail. These are the log lines directly preceding the failed tests:
```
---- command::client::search::interactive::tests::cd_command_lands_in_directory_in_real_shell::case_6_xonsh stdout ----

thread 'command::client::search::interactive::tests::cd_command_lands_in_directory_in_real_shell::case_6_xonsh' (29368) panicked at crates/atuin/src/command/client/search/interactive.rs:3082:>
xonsh failed:
cd @('/build/.tmpliOeUO/a b\'c"d\\e!$HOME')
print($PWD)
cd @('/build/.tmpliOeUO/q\'#x\'##y')
print($PWD)
cd @('/build/.tmpliOeUO/x\'# y')
print($PWD)
cd @('/build/.tmpliOeUO/ends\'#')
print($PWD)
cd @('/build/.tmpliOeUO/`x` $(y) @(z) {a,b} *? [1]')
print($PWD)
cd @('/build/.tmpliOeUO/s ‘x’ ‚y‛')
print($PWD)
cd @('/build/.tmpliOeUO/-lead')
print($PWD)
cd @('/build/.tmpliOeUO/trail ')
print($PWD)
cd @('/build/.tmpliOeUO/semi;amp&pipe|lt<gt>')
print($PWD)
cd @('/build/.tmpliOeUO/~ tilde')
print($PWD)
cd @('/build/.tmpliOeUO/back\\')
print($PWD)
cd @('/build/.tmpliOeUO/é 中')
print($PWD)
```
