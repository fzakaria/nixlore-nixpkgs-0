From: "flaviut" <flaviut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clion,rider: can no longer be updated due to dependencies on unmaintained components
Date: Wed, 25 Nov 2026 23:54:44 +0000
Message-ID: <590447.c7178195148@nixpkgs.nixlore.dev>
In-Reply-To: <590447@nixpkgs.nixlore.dev>
References: <590447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590447#issuecomment-7178195148
X-GitHub-Login: flaviut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are the only callers of these code:


 `Microsoft.Artifacts.Authentication.dll`

 ```csharp
   if (!enableBroker || !RuntimeInformation.IsOSPlatform(OSPlatform.Windows))
       return builder;

   return builder.WithBroker(new BrokerOptions(BrokerOptions.OperatingSystems.Windows))
       .WithParentActivityOrWindow(() => GetConsoleOrTerminalWindow());
 ```

 `Rider.Backend.dll`

 ```csharp
   if (!enableBroker)
       return builder;

   if (RuntimeInformation.IsOSPlatform(OSPlatform.Windows))
   {
       builder.WithBroker(new BrokerOptions(BrokerOptions.OperatingSystems.Windows))
           .WithParentActivityOrWindow(() => parentWindowHandle);
       return builder;
   }

   throw new NotSupportedException(
       "Broker authentication is available only on Windows at the moment");
 ```

So a correct solution here is just:

```
   rm -f \
     "$backend/linux-x64/libmsalruntime.so" \
     "$backend/runtimes/linux-x64/native/libmsalruntime.so"
```
