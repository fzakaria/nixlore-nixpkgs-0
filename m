From: "rajil" <rajil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/unifi: shutdown very slow due to mongodb
Date: Tue, 31 Mar 2026 23:53:17 +0000
Message-ID: <502333.c4166432331@nixpkgs.nixlore.dev>
In-Reply-To: <502333@nixpkgs.nixlore.dev>
References: <502333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502333#issuecomment-4166432331
X-GitHub-Login: rajil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also can confirm `control-group` did not help,

```
Apr 01 05:16:03 nas java[2419445]: 05:16:03,898 |-INFO in ch.qos.logback.core.model.processor.DefaultProcessor@3fce8fd9 - End of configuration.
Apr 01 05:16:03 nas java[2419445]: 05:16:03,898 |-INFO in ch.qos.logback.classic.joran.JoranConfigurator@609bcfb6 - Registering current configuration as safe fallback point
Apr 01 05:16:03 nas java[2419445]: 05:16:03,898 |-INFO in ch.qos.logback.classic.util.ContextInitializer@44be0077 - ch.qos.logback.classic.util.DefaultJoranConfigurator.configure() call lasted 458 milliseconds. ExecutionStatus=DO_NOT_INVOKE_NEXT_IF_ANY
Apr 01 05:16:04 nas java[2250980]: org.tuckey.web.filters.urlrewrite.UrlRewriteFilter INFO: destroy called
Apr 01 05:16:04 nas java[2250980]: Exception in thread "Thread-33" java.lang.IllegalStateException: org.springframework.boot.web.servlet.context.AnnotationConfigServletWebApplicationContext@5d869991 has been closed already
Apr 01 05:16:04 nas java[2250980]:         at org.springframework.context.support.AbstractApplicationContext.assertBeanFactoryActive(AbstractApplicationContext.java:1259)
Apr 01 05:16:04 nas java[2250980]:         at org.springframework.context.support.AbstractApplicationContext.getBean(AbstractApplicationContext.java:1292)
Apr 01 05:16:04 nas java[2250980]:         at com.ubnt.service.NPnaBRwvomeZCxmbU.AmaDUIIi(Unknown Source)
Apr 01 05:16:04 nas java[2250980]:         at com.ubnt.ace.Launcher.lambda$startInCurrentProcess$0(Unknown Source)
Apr 01 05:16:04 nas java[2250980]:         at java.base/java.lang.Thread.run(Thread.java:840)
Apr 01 05:21:05 nas systemd[1]: unifi.service: State 'final-sigterm' timed out. Killing.
Apr 01 05:21:05 nas systemd[1]: unifi.service: Killing process 2251277 (mongod) with signal SIGKILL.
Apr 01 05:21:06 nas systemd[1]: unifi.service: Failed with result 'timeout'.
Apr 01 05:21:06 nas systemd[1]: Stopped UniFi controller daemon.
```
