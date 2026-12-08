From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/temporal: tests: Add Nexus test
Date: Tue, 08 Dec 2026 01:31:48 +0000
Message-ID: <599045.patch.0a52be891b68@nixpkgs.nixlore.dev>
In-Reply-To: <599045@nixpkgs.nixlore.dev>
References: <599045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599045/commits/0a52be891b684f112063b7b4239ce6f175a5eac1
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/temporal.nix                      | 95 +++++++++++++++++++
 .../python-modules/nexus-rpc/default.nix      |  6 +-
 2 files changed, 100 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/temporal.nix b/nixos/tests/temporal.nix
index 9373e5ad3e7e..d6e66b2f840e 100644
--- a/nixos/tests/temporal.nix
+++ b/nixos/tests/temporal.nix
@@ -92,6 +92,94 @@
                         print(f"Result: {result}")
 
 
+                if __name__ == "__main__":
+                    asyncio.run(main())
+              ''
+            )
+            (pkgs.writers.writePython3Bin "temporal-hello-nexus-workflow.py"
+              {
+                libraries = [ pkgs.python3Packages.temporalio ];
+              }
+              # Graciously taken from https://github.com/temporalio/samples-python/blob/main/hello_nexus
+              ''
+                import asyncio
+                from dataclasses import dataclass
+
+                from temporalio import workflow
+                from temporalio.client import Client
+                from temporalio.worker import Worker
+
+                with workflow.unsafe.imports_passed_through():
+                    import nexusrpc
+
+                NEXUS_ENDPOINT = "hello-nexus-endpoint"
+                HANDLER_TASK_QUEUE = "hello-nexus-handler-task-queue"
+                CALLER_TASK_QUEUE = "hello-nexus-caller-task-queue"
+
+
+                @dataclass
+                class MyInput:
+                    name: str
+
+
+                @dataclass
+                class MyOutput:
+                    message: str
+
+
+                @nexusrpc.service
+                class MyNexusService:
+                    my_sync_operation: nexusrpc.Operation[MyInput, MyOutput]
+
+
+                @nexusrpc.handler.service_handler(service=MyNexusService)
+                class MyNexusServiceHandler:
+                    @nexusrpc.handler.sync_operation
+                    async def my_sync_operation(
+                        self, ctx: nexusrpc.handler.StartOperationContext, input: MyInput
+                    ) -> MyOutput:
+                        return MyOutput(message=f"Hello, {input.name} from Nexus!")
+
+
+                @workflow.defn
+                class NexusCallerWorkflow:
+                    @workflow.run
+                    async def run(self, name: str) -> str:
+                        client = workflow.create_nexus_client(
+                            service=MyNexusService,
+                            endpoint=NEXUS_ENDPOINT,
+                        )
+                        result = await client.execute_operation(
+                            MyNexusService.my_sync_operation,
+                            MyInput(name),
+                        )
+                        return result.message
+
+
+                async def main():
+                    client = await Client.connect("localhost:7233")
+
+                    async with (
+                        Worker(
+                            client,
+                            task_queue=HANDLER_TASK_QUEUE,
+                            nexus_service_handlers=[MyNexusServiceHandler()],
+                        ),
+                        Worker(
+                            client,
+                            task_queue=CALLER_TASK_QUEUE,
+                            workflows=[NexusCallerWorkflow],
+                        ),
+                    ):
+                        result = await client.execute_workflow(
+                            NexusCallerWorkflow.run,
+                            "World",
+                            id="hello-nexus-workflow-id",
+                            task_queue=CALLER_TASK_QUEUE,
+                        )
+                        print(f"Result: {result}")
+
+
                 if __name__ == "__main__":
                     asyncio.run(main())
               ''
@@ -319,6 +407,13 @@
       assert workflow_json[0]['execution']['workflowId'] == "hello-activity-workflow-id"
       assert workflow_json[0]['status'] == "WORKFLOW_EXECUTION_STATUS_COMPLETED"
 
+      temporal.log(temporal.wait_until_succeeds(
+        "temporal operator nexus endpoint create --name hello-nexus-endpoint --target-namespace default --target-task-queue hello-nexus-handler-task-queue", timeout=60
+      ))
+
+      out = temporal.wait_until_succeeds("temporal-hello-nexus-workflow.py", timeout=60)
+      assert "Result: Hello, World from Nexus!" in out
+
       temporal.log(temporal.succeed(
         "systemd-analyze security temporal.service | grep -v '✓'"
       ))
diff --git a/pkgs/development/python-modules/nexus-rpc/default.nix b/pkgs/development/python-modules/nexus-rpc/default.nix
index b1b083b68382..470284398833 100644
--- a/pkgs/development/python-modules/nexus-rpc/default.nix
+++ b/pkgs/development/python-modules/nexus-rpc/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   hatchling,
   nix-update-script,
+  nixosTests,
   typing-extensions,
   pyright,
   pytest-asyncio,
@@ -47,7 +48,10 @@ buildPythonPackage rec {
     "nexusrpc"
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    tests = { inherit (nixosTests) temporal; };
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     description = "Nexus Python SDK";
