From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonar/radarr: fix darwin sandbox build
Date: Fri, 20 Feb 2026 17:10:14 +0000
Message-ID: <491217.c3936099361@nixpkgs.nixlore.dev>
In-Reply-To: <491217@nixpkgs.nixlore.dev>
References: <491217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491217#issuecomment-3936099361
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With much difficulty I was able to build vstest locally and run the tests with it.  I found that making this change allows it to work in the sandbox.


```diff
diff --git a/src/Microsoft.TestPlatform.CommunicationUtilities/SocketClient.cs b/src/Microsoft.TestPlatform.CommunicationUtilities/SocketClient.cs
index 5ac70833f..a4fed248d 100644
--- a/src/Microsoft.TestPlatform.CommunicationUtilities/SocketClient.cs
+++ b/src/Microsoft.TestPlatform.CommunicationUtilities/SocketClient.cs
@@ -39,7 +39,7 @@ public class SocketClient : ICommunicationEndPoint
         _cancellation = new CancellationTokenSource();
         _stopped = false;

-        _tcpClient = new TcpClient { NoDelay = true };
+        _tcpClient = new TcpClient("127.0.0.1:0".GetIpEndPoint()) { NoDelay = true };
         _channelFactory = channelFactory;
     }
```

Also using "0.0.0.0" seems to work too, which is strange.  The docs for TcpClient.TcpClient() say:

> This constructor creates a new [TcpClient](https://learn.microsoft.com/en-us/dotnet/api/system.net.sockets.tcpclient?view=net-10.0) and allows the underlying service provider to assign the most appropriate local IP address and port number.

Which sounds suspicious.

@purcell I'm curious if you see it trying to hit `::ffff:127.0.0.1` or something like that.  Maybe it would consider that a remote address?
