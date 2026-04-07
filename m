From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] erlang_26, elixir_1_15, elixir_1_16: remove as EOL
Date: Tue, 07 Apr 2026 17:59:22 +0000
Message-ID: <505827.c4201158362@nixpkgs.nixlore.dev>
In-Reply-To: <505827@nixpkgs.nixlore.dev>
References: <505827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505827#issuecomment-4201158362
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running the NixOS test with confinement enabled, Akkoma appears to fail loading the system CA certificates:

```
[   42.763868] akkoma[1203]: [info] Application pleroma exited: exited in: Pleroma.Application.start(:normal, [])
    ** (EXIT) an exception was raised:
        ** (FunctionClauseError) no function clause matching in :pubkey_os_cacerts.conv_error_reason/1
            (public_key 1.17.1.1) pubkey_os_cacerts.erl:291: :pubkey_os_cacerts.conv_error_reason(:no_cacerts_found)
            (public_key 1.17.1.1) pubkey_os_cacerts.erl:54: :pubkey_os_cacerts.get/0
            (pleroma 3.18.1) lib/pleroma/http/adapter_helper.ex:35: Pleroma.HTTP.AdapterHelper.options/1
            (pleroma 3.18.1) lib/pleroma/application.ex:318: Pleroma.Application.http_children/0
            (pleroma 3.18.1) lib/pleroma/application.ex:68: Pleroma.Application.start/2
            (kernel 10.2.7.3) application_master.erl:295: :application_master.start_it_old/4
[   42.791703] pleroma[1203]: {exit,terminating,[{application_controller,call,2,[{file,"application_controller.erl"},{line,511}]},{application,enqueue_or_start,6,[{file,"application.erl"},{line,380}]},{application,ensure_all_started,3,[{file,"application.erl"},{line,359}]},{elixir,start_cli,0,[{file,"elixir.erl"},{line,195}]},{init,start_it,1,[]},{init,start_em,1,[]},{init,do_boot,3,[]}]}
```

I suspect that this was introduced with OTP 25 and is unrelated to this change. I’ll open a separate PR for the NixOS module to address this.

The non‐confined test works just fine.
