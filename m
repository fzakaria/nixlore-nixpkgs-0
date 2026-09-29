From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] beamPackages.mixRelease: refactor phases into hooks
Date: Tue, 29 Sep 2026 14:49:24 +0000
Message-ID: <563431.c5892675495@nixpkgs.nixlore.dev>
In-Reply-To: <563431@nixpkgs.nixlore.dev>
References: <563431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563431#issuecomment-5892675495
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI this broke nixosTests.akkoma:
```

vm-test-run-akkoma-nonconfined> akkoma-a # [  114.787448] akkoma[1212]: [error] Error during FastHtml.Pool.init_worker/1 callback:
vm-test-run-akkoma-nonconfined> akkoma-a # ** (ErlangError) Erlang error: :emfile:
vm-test-run-akkoma-nonconfined> akkoma-a # 
vm-test-run-akkoma-nonconfined> akkoma-a #   * 1st argument: invalid port name
vm-test-run-akkoma-nonconfined> akkoma-a # 
vm-test-run-akkoma-nonconfined> akkoma-a #     :erlang.open_port({:spawn_executable, "/nix/store/9cmgrg0wgci6jsn64xccwxwhf9329h0v-akkoma-3.19.0/lib/fast_html-2.5.0/priv/fasthtml_worker"}, [:binary, {:packet, 4}, :use_stdio, :exit_status])
vm-test-run-akkoma-nonconfined> akkoma-a #     (fast_html 2.5.0) lib/fast_html/pool.ex:81: FastHtml.Pool.init_worker/1
vm-test-run-akkoma-nonconfined> akkoma-a #     (nimble_pool 1.1.0) lib/nimble_pool.ex:1083: NimblePool.do_apply_worker_callback/4
vm-test-run-akkoma-nonconfined> akkoma-a #     (nimble_pool 1.1.0) lib/nimble_pool.ex:1042: NimblePool.init_worker/5
vm-test-run-akkoma-nonconfined> akkoma-a #     (nimble_pool 1.1.0) lib/nimble_pool.ex:663: NimblePool.handle_info/2
vm-test-run-akkoma-nonconfined> akkoma-a #     (stdlib 6.2.2.5) gen_server.erl:2345: :gen_server.try_handle_info/3
vm-test-run-akkoma-nonconfined> akkoma-a #     (stdlib 6.2.2.5) gen_server.erl:2433: :gen_server.handle_msg/6
vm-test-run-akkoma-nonconfined> akkoma-a #     (stdlib 6.2.2.5) proc_lib.erl:329: :proc_lib.init_p_do_apply/3
```
```
e79e45b0ced625d396cf29e49d3631ad66ecb02c is the first 'bad' commit
commit e79e45b0ced625d396cf29e49d3631ad66ecb02c (HEAD)
Author: Adam C. Stephens <adam@valkor.net>
Date:   Tue Sep 15 00:06:06 2026 -0400

    beamPackages.mixRelease: move fixup to mixReleaseSetupHook
    
    Assisted-By: OpenAI Codex GPT-6 Astra

 pkgs/development/beam-modules/hooks/mix-release-setup-hook.sh | 72 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
 pkgs/development/beam-modules/mix-release.nix                 | 66 ++++++++----------------------------------------------------------
 2 files changed, 80 insertions(+), 58 deletions(-)

```
