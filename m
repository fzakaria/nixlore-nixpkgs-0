From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_fix(runNixOSTest):_QMPAPIError_constructor_refe?= =?utf-8?q?ring_to_wrong_fields_of_qmp_error_m=E2=80=A6?=
Date: Tue, 06 Oct 2026 19:37:50 +0000
Message-ID: <566264.rc4199682480@nixpkgs.nixlore.dev>
In-Reply-To: <566264.patch.1fd39e0c4e0b@nixpkgs.nixlore.dev>
References: <566264@nixpkgs.nixlore.dev> <566264.patch.1fd39e0c4e0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566264#discussion_r4199682480
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-test-driver/qmp-api-error.nix b/nixos/tests/nixos-test-driver/qmp-api-error.nix
> @@ -0,0 +1,22 @@
> [...]
> +    assert machine.qmp_client is not None
> +
> +    try:
> +        machine.qmp_client.send("this-command-does-not-exist")
> +    except QMPAPIError as error:
> +        assert error.class_name == "CommandNotFound"
> +        assert error.description
> +        assert error.transaction_id is None

We do support `t.assert*` for unittest-style assertions and this actually has the benefit that the errors tell you what the expected vs. actual value is.

Please switch to that as that'd make future maintenance of this test easier.
