From: "KevinEdry" <KevinEdry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beads: init at 0.27.2
Date: Fri, 19 Dec 2025 19:19:16 +0000
Message-ID: <464143.c3676239171@nixpkgs.nixlore.dev>
In-Reply-To: <464143@nixpkgs.nixlore.dev>
References: <464143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464143#issuecomment-3676239171
X-GitHub-Login: KevinEdry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `merge_security_test.go:117: Command injection may have occurred - /etc/passwd missing`. It's because the file is not available in sandbox. You may disable these tests on darwin (if you believe it should work on darwin)
> 
> ```
> beads> --- FAIL: TestCleanupMergeArtifacts_CommandInjectionPrevention (0.85s)
> beads>     --- FAIL: TestCleanupMergeArtifacts_CommandInjectionPrevention/shell_metacharacter_semicolon (0.12s)
> beads>         merge_security_test.go:117: Command injection may have occurred - /etc/passwd missing
> beads>     --- FAIL: TestCleanupMergeArtifacts_CommandInjectionPrevention/shell_metacharacter_ampersand (0.11s)
> beads>         merge_security_test.go:117: Command injection may have occurred - /etc/passwd missing
> beads>     --- FAIL: TestCleanupMergeArtifacts_CommandInjectionPrevention/shell_variable_expansion (0.11s)
> beads>         merge_security_test.go:117: Command injection may have occurred - /etc/passwd missing
> beads>     --- FAIL: TestCleanupMergeArtifacts_CommandInjectionPrevention/command_substitution_backticks (0.11s)
> beads>         merge_security_test.go:117: Command injection may have occurred - /etc/passwd missing
> beads>     --- FAIL: TestCleanupMergeArtifacts_CommandInjectionPrevention/command_substitution_dollar-paren (0.11s)
> beads>         merge_security_test.go:117: Command injection may have occurred - /etc/passwd missing
> beads>     --- FAIL: TestCleanupMergeArtifacts_CommandInjectionPrevention/normal_backup_file (0.11s)
> beads>         merge_security_test.go:117: Command injection may have occurred - /etc/passwd missing
> beads>     --- FAIL: TestCleanupMergeArtifacts_CommandInjectionPrevention/backup_with_spaces (0.11s)
> beads>         merge_security_test.go:117: Command injection may have occurred - /etc/passwd missing
> beads>     --- FAIL: TestCleanupMergeArtifacts_CommandInjectionPrevention/path_traversal_attempt (0.06s)
> beads>         merge_security_test.go:105: File "../../backup_etc_passwd" still exists after cleanup - this is OK if not tracked
> beads>         merge_security_test.go:117: Command injection may have occurred - /etc/passwd missing
> ```

Yeah it should work in Darwin so I disabled these tests.
I also updated the code based on your previous comments.
