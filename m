From: "arthurrump" <arthurrump@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hardware.opentabletdriver: Stuck on "Connecting to OpenTabletDriver Daemon" after upgrade to 25.11
Date: Tue, 09 Dec 2025 21:17:24 +0000
Message-ID: <469340.c3634318470@nixpkgs.nixlore.dev>
In-Reply-To: <469340@nixpkgs.nixlore.dev>
References: <469340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469340#issuecomment-3634318470
X-GitHub-Login: arthurrump
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I created a minimal configuration with basically just Gnome and the opentabletdriver enabled (alongside secure boot and root on zfs, so I could just reboot into it). The issue remains there, with the same symptoms. Then I tried downgrading that config to 25.05 to test what an upgrade would look like, but now it is also failing on 25.05, though with slightly different symptoms:

```
❯ journalctl -b 0 --user | grep otd-daemon
dec 09 21:43:47 blipa otd-daemon[2023]: [Plugin:Debug]        Loading plugin 'DualActionBinds'
dec 09 21:43:47 blipa otd-daemon[2023]: [Plugin:Debug]        Loading plugin 'Slimy Scylla'
dec 09 21:43:47 blipa otd-daemon[2023]: [Detect:Info]        Searching for tablets...
dec 09 21:43:47 blipa otd-daemon[2023]: [Detect:Debug]        Searching for tablet 'Acepen AP1060'
...
dec 09 21:43:47 blipa otd-daemon[2023]: [Detect:Debug]        Searching for tablet 'XP-Pen Star G960S'
dec 09 21:43:47 blipa otd-daemon[2023]: [Detect:Info]        No tablets were detected.
dec 09 21:43:47 blipa otd-daemon[2023]: [SocketException:Fatal]        Address already in use
dec 09 21:43:47 blipa otd-daemon[2023]:    at System.Net.Sockets.Socket.UpdateStatusAfterSocketErrorAndThrowException(SocketError error, Boolean disconnectOnFailure, String callerName)
dec 09 21:43:47 blipa otd-daemon[2023]:    at System.Net.Sockets.Socket.DoBind(EndPoint endPointSnapshot, SocketAddress socketAddress)
dec 09 21:43:47 blipa otd-daemon[2023]:    at System.Net.Sockets.Socket.Bind(EndPoint localEP)
dec 09 21:43:47 blipa otd-daemon[2023]:    at System.IO.Pipes.NamedPipeServerStream.SharedServer..ctor(String path, Int32 maxCount, Boolean isFirstPipeInstance)
dec 09 21:43:47 blipa otd-daemon[2023]:    at System.IO.Pipes.NamedPipeServerStream.SharedServer.Get(String path, Int32 maxCount, PipeOptions pipeOptions)
dec 09 21:43:47 blipa otd-daemon[2023]:    at System.IO.Pipes.NamedPipeServerStream.Create(String pipeName, PipeDirection direction, Int32 maxNumberOfServerInstances, PipeTransmissionMode transmissionMode, PipeOptions options, Int32 inBufferSize, Int32 outBufferSize, HandleInheritability inheritability)
dec 09 21:43:47 blipa otd-daemon[2023]:    at System.IO.Pipes.NamedPipeServerStream..ctor(String pipeName, PipeDirection direction, Int32 maxNumberOfServerInstances, PipeTransmissionMode transmissionMode, PipeOptions options)
dec 09 21:43:47 blipa otd-daemon[2023]:    at OpenTabletDriver.Desktop.RPC.RpcHost`1.CreateStream() in /build/source/OpenTabletDriver.Desktop/RPC/RpcHost.cs:line 55
dec 09 21:43:47 blipa otd-daemon[2023]:    at OpenTabletDriver.Desktop.RPC.RpcHost`1.Run(T host) in /build/source/OpenTabletDriver.Desktop/RPC/RpcHost.cs:line 26
dec 09 21:43:47 blipa otd-daemon[2023]:    at OpenTabletDriver.Daemon.Program.Main(String[] args) in /build/source/OpenTabletDriver.Daemon/Program.cs:line 102
dec 09 21:43:49 blipa otd-daemon[2158]: [Plugin:Debug]        Loading plugin 'DualActionBinds'
dec 09 21:43:49 blipa otd-daemon[2158]: [Plugin:Debug]        Loading plugin 'Slimy Scylla'
dec 09 21:43:49 blipa otd-daemon[2158]: [Detect:Info]        Searching for tablets...
dec 09 21:43:49 blipa otd-daemon[2158]: [Detect:Debug]        Searching for tablet 'Acepen AP1060'
...
dec 09 21:43:49 blipa otd-daemon[2158]: [Detect:Debug]        Searching for tablet 'XP-Pen Star G960S'
dec 09 21:43:49 blipa otd-daemon[2158]: [Detect:Info]        No tablets were detected.
dec 09 21:43:49 blipa otd-daemon[2158]: [SocketException:Fatal]        Address already in use
dec 09 21:43:49 blipa otd-daemon[2158]:    at System.Net.Sockets.Socket.UpdateStatusAfterSocketErrorAndThrowException(SocketError error, Boolean disconnectOnFailure, String callerName)
dec 09 21:43:49 blipa otd-daemon[2158]:    at System.Net.Sockets.Socket.DoBind(EndPoint endPointSnapshot, SocketAddress socketAddress)
dec 09 21:43:49 blipa otd-daemon[2158]:    at System.Net.Sockets.Socket.Bind(EndPoint localEP)
dec 09 21:43:49 blipa otd-daemon[2158]:    at System.IO.Pipes.NamedPipeServerStream.SharedServer..ctor(String path, Int32 maxCount, Boolean isFirstPipeInstance)
dec 09 21:43:49 blipa otd-daemon[2158]:    at System.IO.Pipes.NamedPipeServerStream.SharedServer.Get(String path, Int32 maxCount, PipeOptions pipeOptions)
dec 09 21:43:49 blipa otd-daemon[2158]:    at System.IO.Pipes.NamedPipeServerStream.Create(String pipeName, PipeDirection direction, Int32 maxNumberOfServerInstances, PipeTransmissionMode transmissionMode, PipeOptions options, Int32 inBufferSize, Int32 outBufferSize, HandleInheritability inheritability)
dec 09 21:43:49 blipa otd-daemon[2158]:    at System.IO.Pipes.NamedPipeServerStream..ctor(String pipeName, PipeDirection direction, Int32 maxNumberOfServerInstances, PipeTransmissionMode transmissionMode, PipeOptions options)
dec 09 21:43:49 blipa otd-daemon[2158]:    at OpenTabletDriver.Desktop.RPC.RpcHost`1.CreateStream() in /build/source/OpenTabletDriver.Desktop/RPC/RpcHost.cs:line 55
dec 09 21:43:49 blipa otd-daemon[2158]:    at OpenTabletDriver.Desktop.RPC.RpcHost`1.Run(T host) in /build/source/OpenTabletDriver.Desktop/RPC/RpcHost.cs:line 26
dec 09 21:43:49 blipa otd-daemon[2158]:    at OpenTabletDriver.Daemon.Program.Main(String[] args) in /build/source/OpenTabletDriver.Daemon/Program.cs:line 102
```

This continues on for a few more times, until systemd decides there have been enough attempts.

Notable here is that `journalctl --user` and plain `journalctl` show the same logs in this case, so there is no other process started before the first one that fails. Somehow, some state must have become messed up, but I'm completely lost on how that could've happened or how I can find out.

I also originally verified that the issue was introduced in the upgrade to 25.11 by booting into my last 25.05 build through the boot menu, where it worked normally. So that now makes me extra confused... Any pointers on how to debug this would be much appreciated!

I have published the minimal configuration I tested (now at 25.05) at https://github.com/arthurrump/configuration-469340.
