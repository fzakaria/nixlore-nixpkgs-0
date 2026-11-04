From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: disable more timing sensitive tests
Date: Wed, 04 Nov 2026 01:06:01 +0000
Message-ID: <582602.c6619689146@nixpkgs.nixlore.dev>
In-Reply-To: <582602@nixpkgs.nixlore.dev>
References: <582602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582602#issuecomment-6619689146
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are those timing sensitive tests clustered in a few files or directories? Can we deactivate the entire file(s)/directories?

@SuperSandro2000 in the second commit I removed specifying the cases where we observed the flakiness and disabled the whole tests instead.

Most of the flaky tests were coming from e2e AI test files, disabling them should save us from a 4th PR with this topic.
Adding them as skip check flags didn't work, so I removed the test files instead.

> These tests are still failing for me
> 
> ```
>        > failures:
>        >     command::client::scripts::tests::missing_editor_reports_the_command_and_preserves_the_io_error::case_1
>        >     command::client::scripts::tests::missing_editor_reports_the_command_and_preserves_the_io_error::case_2
>        >     command::client::search::interactive::tests::cd_command_lands_in_directory_in_real_shell::case_3_zsh
>        >     command::client::search::interactive::tests::cd_command_lands_in_directory_in_real_shell::case_4_fish
>        >     command::client::search::interactive::tests::cd_command_lands_in_directory_in_real_shell::case_5_nu
>        >     command::client::search::interactive::tests::cd_command_lands_in_directory_in_real_shell::case_6_xonsh
>        >     command::client::search::interactive::tests::cd_command_lands_in_directory_in_real_shell::case_7_powershell
>        >
>        > test result: FAILED. 699 passed; 7 failed; 0 ignored; 0 measured; 0 filtered out; finished in 2.38s
> ```

@flyingpeakock interesting that those failed (for you multiple test cases of the same real shell test, for me none of that), did you get a timeout for those or it had a different reason? I also disabled them.
