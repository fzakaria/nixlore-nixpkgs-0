From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonvpn-gui: 4.12.0 -> 4.13.0
Date: Fri, 05 Dec 2025 11:10:58 +0000
Message-ID: <467902.r3544257098@nixpkgs.nixlore.dev>
In-Reply-To: <467902@nixpkgs.nixlore.dev>
References: <467902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467902#pullrequestreview-3544257098
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I experienced a crash at the first launch. Otherwise it worked.
```
protonvpn-app
2025-12-05T11:09:02.311732+00:00 | proton.vpn.split_tunneling.interface:52 | WARNING | Split tunneling backend not found
2025-12-05T11:09:03.759086+00:00 | proton.vpn.core.connection:508 | INFO | CONN:STATE_CHANGED | Disconnected (initial state)
2025-12-05T11:09:03.793250+00:00 | proton.vpn.app.gtk.app:57 | INFO | APP:PROCESS_START | self=<app.App object at 0x7f4804839e80 (proton+vpn+app+gtk+app+App at 0x5615db2987d0)>
2025-12-05T11:09:04.305114+00:00 | proton.vpn.core.api:147 | WARNING | is_fido2_lib_available is deprecated, use is_fido2_available instead
2025-12-05T11:09:04.371658+00:00 | proton.vpn.core.refresher.vpn_data_refresher:200 | INFO | APP.VPN_DATA_REFRESHER:ENABLE | VPN data refresher service enabled.
2025-12-05T11:09:04.372448+00:00 | proton.vpn.core.refresher.vpn_data_refresher:208 | INFO | Next client config refresh scheduled in 0:00:00
2025-12-05T11:09:04.373076+00:00 | proton.vpn.core.refresher.vpn_data_refresher:217 | INFO | Next server list refresh scheduled in 0:00:00
2025-12-05T11:09:04.384381+00:00 | proton.vpn.core.refresher.vpn_data_refresher:226 | INFO | Next certificate refresh scheduled in 0:00:00
2025-12-05T11:09:04.384946+00:00 | proton.vpn.core.refresher.vpn_data_refresher:235 | INFO | Next feature flags refresh scheduled in 0:00:00
2025-12-05T11:09:04.386175+00:00 | proton.vpn.session.utils:108 | INFO | API:REQUEST | '/vpn/v2/clientconfig'
2025-12-05T11:09:04.388214+00:00 | proton.vpn.session.utils:108 | INFO | API:REQUEST | '/vpn/v1/logicals?SecureCoreFilter=all'
2025-12-05T11:09:04.397795+00:00 | proton.vpn.session.utils:108 | INFO | API:REQUEST | '/vpn/v1/certificate'
2025-12-05T11:09:04.398670+00:00 | proton.vpn.session.utils:108 | INFO | API:REQUEST | '/feature/v2/frontend'
2025-12-05T11:09:04.586816+00:00 | proton.vpn.app.gtk.services.reconnector.reconnector:96 | INFO | VPN reconnector enabled.
2025-12-05T11:09:05.410051+00:00 | proton.vpn.session.utils:112 | INFO | API:RESPONSE | '/vpn/v2/clientconfig'
2025-12-05T11:09:05.411289+00:00 | proton.vpn.core.refresher.client_config_refresher:95 | INFO | Next client config refresh scheduled in 2:30:56.520890
2025-12-05T11:09:05.522992+00:00 | proton.vpn.app.gtk.controller:183 | INFO | APP.STARTUP:STARTUP_ACTIONS | Running startup actions
2025-12-05T11:09:05.523402+00:00 | proton.vpn.app.gtk.widgets.vpn.vpn_widget:199 | INFO | APP.VPN:WIDGET_READY | VPN widget is ready (load time: 1.15 seconds)
2025-12-05T11:09:05.752004+00:00 | proton.vpn.app.gtk.services.reconnector.reconnector:181 | INFO | Network connectivity was detected.
2025-12-05T11:09:05.752566+00:00 | proton.vpn.app.gtk.utils.exception_handler:150 | WARNING | API:WARNING | Authentication required.
2025-12-05T11:09:05.760921+00:00 | proton.vpn.connection.states:138 | WARNING | CONN:WARNING | DISCONNECTED state received unexpected event: Down
2025-12-05T11:09:05.761922+00:00 | proton.vpn.app.gtk.services.reconnector.reconnector:103 | INFO | VPN reconnector disabled.
2025-12-05T11:09:05.763733+00:00 | proton.vpn.core.refresher.vpn_data_refresher:194 | INFO | APP.VPN_DATA_REFRESHER:DISABLE | VPN data refresher service disabled.
2025-12-05T11:09:05.765680+00:00 | asyncio:1879 | ERROR | Exception in callback Scheduler._on_task_done()
handle: <Handle Scheduler._on_task_done()>
Traceback (most recent call last):
  File "/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/lib/python3.13/asyncio/events.py", line 89, in _run
    self._context.run(self._callback, *self._args)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/b6ip5v6yjy347fadnq6grjc8ihnfwaxb-python3.13-proton-vpn-api-core-4.13.2/lib/python3.13/site-packages/proton/vpn/core/refresher/scheduler.py", line 197, in _on_task_done
    task_record = next(filter(lambda record: record.background_task == task, self._task_list))
StopIteration
2025-12-05T11:09:05.889953+00:00 | proton.vpn.app.gtk.utils.exception_handler:150 | WARNING | API:WARNING | Authentication required.
2025-12-05T11:09:11.393583+00:00 | proton.vpn.app.gtk.utils.exception_handler:278 | CRITICAL | APP:CRASH | Unexpected error.
Traceback (most recent call last):
  File "/nix/store/c0izcj43lbi36d5r1yji05frxdqnqrjz-protonvpn-gui-4.13.0/lib/python3.13/site-packages/proton/vpn/app/gtk/utils/glib.py", line 35, in wrapper_function
    function(*args, **kwargs)
    ~~~~~~~~^^^^^^^^^^^^^^^^^
  File "/nix/store/c0izcj43lbi36d5r1yji05frxdqnqrjz-protonvpn-gui-4.13.0/lib/python3.13/site-packages/proton/vpn/app/gtk/widgets/main/notifications.py", line 97, in _generate_and_show_dialog
    self.error_dialog.destroy()
    ^^^^^^^^^^^^^^^^^^^^^^^^^
AttributeError: 'NoneType' object has no attribute 'destroy'
```
