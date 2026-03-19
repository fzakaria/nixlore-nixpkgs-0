From: "frankitox" <frankitox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] objection: fix missing android dependencies and objection agent
Date: Thu, 19 Mar 2026 15:58:32 +0000
Message-ID: <498541.c4091239718@nixpkgs.nixlore.dev>
In-Reply-To: <498541@nixpkgs.nixlore.dev>
References: <498541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498541#issuecomment-4091239718
X-GitHub-Login: frankitox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Is this the stacktrace you get when trying to run objection?
```
objection start
Traceback (most recent call last):
  File "/nix/store/y7bc6wgdrn9qyaw6kzq6s8cpa09bc0zw-objection-1.12.3/bin/.objection-wrapped", line 9, in <module>
    sys.exit(cli())
             ~~~^^
  File "/nix/store/ny60z6hk0fis7a3gsnwdgxy3xm77gvql-python3.13-click-8.3.1/lib/python3.13/site-packages/click/core.py", line 1485, in __call__
    return self.main(*args, **kwargs)
           ~~~~~~~~~^^^^^^^^^^^^^^^^^
  File "/nix/store/ny60z6hk0fis7a3gsnwdgxy3xm77gvql-python3.13-click-8.3.1/lib/python3.13/site-packages/click/core.py", line 1406, in main
    rv = self.invoke(ctx)
  File "/nix/store/ny60z6hk0fis7a3gsnwdgxy3xm77gvql-python3.13-click-8.3.1/lib/python3.13/site-packages/click/core.py", line 1873, in invoke
    return _process_result(sub_ctx.command.invoke(sub_ctx))
                           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File "/nix/store/ny60z6hk0fis7a3gsnwdgxy3xm77gvql-python3.13-click-8.3.1/lib/python3.13/site-packages/click/core.py", line 1269, in invoke
    return ctx.invoke(self.callback, **ctx.params)
           ~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ny60z6hk0fis7a3gsnwdgxy3xm77gvql-python3.13-click-8.3.1/lib/python3.13/site-packages/click/core.py", line 824, in invoke
    return callback(*args, **kwargs)
  File "/nix/store/y7bc6wgdrn9qyaw6kzq6s8cpa09bc0zw-objection-1.12.3/lib/python3.13/site-packages/objection/console/cli.py", line 135, in start
    agent = get_agent()
  File "/nix/store/y7bc6wgdrn9qyaw6kzq6s8cpa09bc0zw-objection-1.12.3/lib/python3.13/site-packages/objection/console/cli.py", line 21, in get_agent
    agent = Agent(AgentConfig(
        name=state_connection.name,
    ...<8 lines>...
        uid=state_connection.uid
    ))
  File "/nix/store/y7bc6wgdrn9qyaw6kzq6s8cpa09bc0zw-objection-1.12.3/lib/python3.13/site-packages/objection/utils/agent.py", line 132, in __init__
    raise Exception(f'Unable to locate Objection agent sources at: {self.agent_path}. '
                    'If this is a development install, check the wiki for more '
                    'information on building the agent.')
Exception: Unable to locate Objection agent sources at: /nix/store/y7bc6wgdrn9qyaw6kzq6s8cpa09bc0zw-objection-1.12.3/lib/python3.13/site-packages/objection/agent.js. If this is a development install, check the wiki for more information on building the agent.
```
Either way, I hope this gets merged soon.
