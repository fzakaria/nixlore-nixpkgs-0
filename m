From: "polyfloyd" <polyfloyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyrefly: 0.34.0 -> 0.43.1
Date: Wed, 05 Nov 2025 15:46:32 +0000
Message-ID: <458544.c3491987415@nixpkgs.nixlore.dev>
In-Reply-To: <458544@nixpkgs.nixlore.dev>
References: <458544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458544#issuecomment-3491987415
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeing a build error on x86_64-linux:
````
error: Cannot build '/nix/store/j7w4prfl642l2gahzb1npbj22n86pzfv-pyrefly-0.40.0.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/b9wldg1ssi415p3k3inbxya67k65fvf7-pyrefly-0.40.0
       Last 25 log lines:
       > client--->server {"id":2,"result":[{"pythonPath":"/build/pyrefly_lsp_testNqXtp7/custom_interpreter/bin/python"}]}
       > ERROR Failed to query interpreter at /build/pyrefly_lsp_testNqXtp7/custom_interpreter/bin/python, falling back to default Python environment settings
       > No such file or directory (os error 2)
       > Client configuration applied to workspace: None
       > DEBUG Running epoch 1 of run 4
       > DEBUG Running epoch 1 of run 5
       > DEBUG Committing transaction
       > Invalidated config, prepare to recheck open files.
       > DEBUG Running epoch 1 of run 6
       > DEBUG Committing transaction
       > Validated open files and committed transaction.
       > client<---server {"method":"textDocument/publishDiagnostics","params":{"diagnostics":[{"code":"missing-import","codeDescription":{"href":"https://pyrefly.org/en/docs/error-kinds/#missing-import"},"message":"Could not find import of `custom_module`\n  Looked in these locations:\n  Fallback search path (guessed from project_includes): [\"/build/pyrefly_lsp_testNqXtp7/custom_interpreter/src\"]","range":{"end":{"character":37,"line":5},"start":{"character":0,"line":5}},"severity":1,"source":"Pyrefly"}],"uri":"file:///build/pyrefly_lsp_testNqXtp7/custom_interpreter/src/foo.py"}}
       >
       > thread 'test::lsp::lsp_interaction::configuration::test_pythonpath_change' panicked at pyrefly/lib/test/lsp/lsp_interaction/object_model.rs:517:21:
       > Timeout waiting for message: publishDiagnostics notification with 0 errors for file: /build/pyrefly_lsp_testNqXtp7/custom_interpreter/src/foo.py
       > waiting for connection to close
       >
       >
       > failures:
       >     test::lsp::lsp_interaction::configuration::test_pythonpath_change
       >     test::lsp::lsp_interaction::configuration::test_workspace_pythonpath_ignored_when_set_in_config_file
       >
       > test result: FAILED. 2621 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 62.33s
       >
       > error: test failed, to rerun pass `--lib`
       For full logs, run:
         nix log /nix/store/j7w4prfl642l2gahzb1npbj22n86pzfv-pyrefly-0.40.0.drv
```
